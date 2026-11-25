# Pemetaan data Medinfras → aplikasi

Hasil membaca **struktur** database `MS_CHSBY_TEST` (SQL Server 10.10.110.3, login baca saja `db_datareader`)
pada 30 Okt 2026. Hanya nama kolom dan kode yang dibaca, bukan isi data pasien.
Dipakai untuk merancang **server perantara** (lihat README). Aplikasi tidak pernah terhubung langsung ke database.

Catatan umum:
- Kolom berawalan `GC…` berisi kode standar Medinfras, format `Xnnn^nnn` (mis. `X079^003`).
- Kunci antar-view: `VisitID` (kunjungan), `RegistrationID` / `RegistrationNo` (No. registrasi), `MRN` (pasien).
- Database test berisi salinan data sampai ±21 Okt 2026 (IGD) dan 31 Jul 2026 (hasil lab).
- *Compatibility level* lama: `STRING_AGG` tidak tersedia; pakai `FOR XML PATH` bila perlu.

## Per layar

| Layar / model | View | Kolom utama |
|---|---|---|
| Daftar pasien IGD (`PasienIgd`) | `vConsultVisitEmergency` | `RegistrationNo`, `MedicalNo`, `PatientName`, `ageinyear`, `Gender`, `BedCode`, `ActualVisitTime`, `ParamedicID`/`ParamedicName` (DPJP → "Pasien saya"), `GCVisitStatus`, `BusinessPartnerName` |
| Triage | `vConsultVisitTriage` (join `VisitID`) | `GCTriage`, `Triage`, `TriageColor` |
| Keluhan & anamnesa | `vChiefComplaint` (join `VisitID`) | `ChiefComplaintText`, `HPISummary`, `PastMedicalHistory`, `PastMedicationHistory`, `IsAutoAnamnesis`/`IsAlloAnamnesis`, `ObservationDate/Time`, `ParamedicName` |
| Planning → catatan hasil penunjang | `vChiefComplaint` | `DiagnosticResultSummary`, `PlanningSummary` |
| Alergi | `vPatientAllergy` (join `MRN`) | `Allergen`, `AllergenType`, `AllergySeverity`, `Reaction`, `IsDeleted` |
| Tanda vital (header & kajian) | `vVitalSignDt` (join `VisitID`) | `ObservationDate/Time`, `VitalSignLabel`, `VitalSignValue`, `ValueUnit`, `IsDisplayInBanner`, `DisplayOrder` |
| Assessment (ICD-10) | `vPatientDiagnosis` | `DiagnoseID`, `DiagnoseName`, `DiagnoseType`, `FinalDiagnosisID/Name` |
| CPPT (`Cppt`) | `vPatientVisitNote` | `SubjectiveText`/`ObjectiveText`/`AssessmentText`/`PlanningText`, `NoteDate/Time`, `ParamedicName`, `PPA`, `GCParamedicMasterType` (filter Dokter/Perawat), `IsVerified`, `VerifiedPhysicianName`, `VerifiedDateTime` |
| Disposisi | `vConsultVisitEmergency`, `vRegistrationPatientEmergencyToInpatient` | `DischargeDate/Time`, `DischargeMethod`, `DischargeCondition`; rawat inap: `InpatientRegistrationNo`, `ServiceUnitNameTo`, `InpatientClass` |
| Order lab + tahap (`OrderLab`) | `vTestOrderHd` | `TestOrderNo`, `IsCITO`, `TestOrderDate/Time` (dipesan), `SpecimenTakenDate/Time` (sampel), `OrderStatus`, `ParamedicName` (pengirim) |
| Hasil lab (`HasilLab`) | `vLaboratoryResultHd` + `vLaboratoryResultDt` | `FractionName1` (item), `MetricResultValue`/`TextValue`, `MetricUnit`, `ReferenceRange`, `ResultFlag`, `IsNormal`, `IsVerified`, `VerifiedDate`, `ResultDate/Time` |
| Nilai kritis + status konfirmasi | `vLaboratoryResultDt` + `vPatientVisitNote` | flag `HH`/`LL`; laporan nilai kritis = catatan dengan `IsPanicValueReporting = 1` |
| Radiologi | `vDiagnosticImagingResultHd` / `…Dt` | perlu dipelajari |
| Pengkajian perawat · ABCDE | `vNurseChiefComplaint` (join `VisitID`) | `GCAirway`, `GCBreathing`, `GCCirculation`, `GCDisability`, `GCExposure`, `GCTriage`, `TriageByParamedicName`, `ChiefComplaintDate/Time`, `ParamedicName`, `IsFastTrack`, `VisitReason` |
| Pemeriksaan fisik per sistem | `vReviewOfSystemHd` + `vReviewOfSystemDt` | `GCROSystem`/`ROSystem`, `IsNormal`, `IsNotExamined`, `Remarks` (temuan); header: `ObservationDate/Time`, `ParamedicName`, `GCParamedicMasterType` |
| Skrining gizi (MST) | `vMSTAssessment` | `MSTScore`, `AssessmentDate/Time`, `WeightChangedStatus`, `IsReducedFoodIntake` |
| EWS | `vEWSAssessment` | `EWSScore`, `EWSAssessmentType` (MEWS/PEWS/NEWS/MEOWS), `IsEWSAlert`, `AssessmentDate/Time` |

## Kode penting

| Kode | Arti |
|---|---|
| `X079^001…005` | Triage **Level 1–5** (skala 5 tingkat seperti ATS); `X079^006` = Death on Arrival. Banyak kunjungan tanpa triage (`NULL`). |
| `X020^001…007` | Status kunjungan: Open, Checked-In, Receiving Treatment, Physician Discharge, Discharged, Cancelled, Closed. Pasien IGD aktif ≈ `002`/`003`. |
| `X019^001` / `X019^002` | Jenis PPA: Dokter / Perawat (juga Bidan, Apoteker, Nutritionist, dll.). |
| `ResultFlag` | `N` normal, `H`/`L` tinggi/rendah, `HH`/`LL` kritis, `*` abnormal (non-angka, mis. positif). |
| `X098^…` | Sistem pemeriksaan fisik: Kepala `025`, Mata `69`, THT `68`, Leher `026`, Thorax `009`, Abdomen `012`, Genitalia `67`, Extremities `013`, Neurologis `033`. |
| `X558^…` | Jenis EWS: PEWS `001`, MEWS `002`, MEOWS `003`, NEWS `004`. |

Nama kode diambil dari tabel **`StandardCode`** (`StandardCodeID` → `StandardCodeName`). ABCDE (yang dicetak tebal = abnormal, diberi warna di aplikasi):

| | Kode | Nilai |
|---|---|---|
| A | `X042^…` | `01` Tidak ada sumbatan · **`02` Snoring · `03` Gurgling · `04` Stridor** |
| B | `X043^…` | `02` Tidak sesak · **`01` Sesak napas · `03` Tidak napas** |
| C | `X049^…` | `01` Nadi kuat · `03` Nadi teratur · `05` Akral hangat · **`02` Nadi lemah · `04` Tidak teratur · `06` Akral dingin · `07` Sianosis** |
| D | `X050^…` | `01` Sadar · **`02` Tidak sadar** |
| E | `X054^…` | `02` Tidak ada luka · **`01` Ada luka** |

## Form HTML: jangan dibongkar
Kolom `…Layout` (`PhysicalExamLayout`, `AssessmentFormLayout`, dll.) berisi **halaman form HTML** Medinfras
(sampai ±118 ribu karakter, termasuk JavaScript penghitung skor); `…Values` menyimpan jawaban per kontrol form.
Membongkarnya rapuh (berubah bila RS mengubah form). Aplikasi cukup memakai kolom terstruktur:
- EWS → `EWSAssessmentType`, `EWSScore`, `IsEWSAlert`. Tampilkan jenisnya ("MEWS 2"), karena skor antar jenis tidak setara.
- Pemeriksaan fisik → `vReviewOfSystemDt` (sistem, `IsNormal`, `Remarks`), bukan form fisik perawat.
- Form perawat juga memuat "Masalah Keperawatan" (asuhan keperawatan): di luar lingkup tahap 1.

## Catatan dari pengecekan jumlah data (5 kunjungan IGD, Jul 2026)
- Semua punya: pemeriksaan fisik (18 baris = 9 sistem × dokter & perawat), vital, CPPT, kajian dokter, diagnosa.
- EWS hanya 1 dari 5; **MST 0 dari 5** → kemungkinan MST tidak dipakai di IGD. Konfirmasi ke tim klinis sebelum
  mempertahankan bagian MST di Kajian bagian 4.

## Belum ditemukan / perlu ditanyakan
- Pemetaan akun login dokter ↔ `ParamedicID` (untuk "Pasien saya").
- Isi baris data (format jam, satuan, teks) belum dilihat: pengambilan contoh data pasien diblokir pengaman
  *PII*; butuh izin eksplisit / persetujuan RS, atau contoh yang disamarkan dari DBeaver.
- Nilai **sebelumnya** dan **tren** lab: perlu query hasil lab kunjungan lalu per `MRN` + item.
- PDF hasil lab resmi: `ResultAttachment` di `vLaboratoryResultDt` perlu dicek isinya.
