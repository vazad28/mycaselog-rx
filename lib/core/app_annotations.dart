enum CaseDetailsTabsEnum {
  basic,
  template,
  timeline,
  dynamic,
}

enum AnesthesiaTypes {
  general,
  spinal,
  regional,
  local,
  tiva,
  mac,
}

enum AnesthesiaBlock {
  scalene,
  popliteal,
  femoral,
  ankle,
  interscalene,
  supraclavicular,
  infraclavicular,
  axillary,
  adductorCanal,
  fasciaIliaca,
  paravertebral,
  spinal,
  epidural,
  caudal,
  tAp, // Transversus Abdominis Plane
}

enum SurgicalSpeciality {
  bariatricSurgery,
  cardiothoracicSurgery,
  colonAndRectalSurgery,
  craniofacialSurgery,
  esophagealSurgery,
  generalSurgery,
  gynecologicSurgery,
  handSurgery,
  neuroSurgery,
  oncologySurgery,
  ophthalmologySurgery,
  oralAndMaxillofacialSurgery,
  orthopedicSurgery,
  otolaryngologySurgery,
  pediatricSurgery,
  plasticSurgery,
  surgicalCriticalCareSurgery,
  surgicalOncologySurgery,
  thoracicSurgery,
  transplantSurgery,
  traumaSurgery,
  urologySurgery,
  vascularSurgery,
  noSpeciality,
}

enum ActivableCaseField {
  gender,
  yob,
  phone,
  address,
  bmi,
  asa,
  ebl,
  side,
  location,
  assistants,
  anesthesia,
  anesthesiaBlock,
  pcp,
  icd,
  cpt,
}

enum SearchType { cases, media }

enum SearchContentType { initials, name, comments, all }

enum SearchResultsViewStyle { list, grid }
