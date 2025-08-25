class Data {
  int? eMPLOYEEID;
  String? eMPLOYEENAME;
  int? rEPORTINGMNGRID;
  String? rEPORTINGMNGRNAME;
  String? dEPOSITS;
  String? aVGDEPOSITS;
  String? aVGBUSINESS;
  String? bUSINESS;
  int? bALANCE;
  int? aCTIVE;
  int? iNACTIVE;
  int? tOTAL;
  String? mOBILEPHONE;
  String? eMAILID;
  int? mNGRCNT;
  int? aCHIEVEDAMOUNT;
  int? tARGETAMOUNT;
  int? dAYWISEACHIEVED;
  int? dAYWISETARGET;
  int? aMOUNTS;
  int? gROSSAMOUNT;
  int? oRDERS;
  int? nETAMOUNT;
  int? sAMPLES;
  int? lABBUSINESS;
  int? rADBUSINESS;
  String? cOMPANYIDS;
  String? iSLOCKREQ;
  String? eMPLOYEECD;
  String? cOMPANYWISELASTPAYMENT;
  String? cOMPANYCDS;
  String? cMPAMOUNTS;
  String? iNVENTORYPURCHASE;
  String? iNVENTORYCONSUMPTION;
  String? fLAG;
  String? dATERANGE;
  String? fLAGNEW;
  String? lASTREFRESHDT;

  Data({
    this.eMPLOYEEID,
    this.eMPLOYEENAME,
    this.rEPORTINGMNGRID,
    this.rEPORTINGMNGRNAME,
    this.dEPOSITS,
    this.aVGDEPOSITS,
    this.aVGBUSINESS,
    this.bUSINESS,
    this.bALANCE,
    this.aCTIVE,
    this.iNACTIVE,
    this.tOTAL,
    this.mOBILEPHONE,
    this.eMAILID,
    this.mNGRCNT,
    this.aCHIEVEDAMOUNT,
    this.tARGETAMOUNT,
    this.dAYWISEACHIEVED,
    this.dAYWISETARGET,
    this.aMOUNTS,
    this.gROSSAMOUNT,
    this.oRDERS,
    this.nETAMOUNT,
    this.sAMPLES,
    this.lABBUSINESS,
    this.rADBUSINESS,
    this.cOMPANYIDS,
    this.iSLOCKREQ,
    this.eMPLOYEECD,
    this.cOMPANYWISELASTPAYMENT,
    this.cOMPANYCDS,
    this.cMPAMOUNTS,
    this.iNVENTORYPURCHASE,
    this.iNVENTORYCONSUMPTION,
    this.fLAG,
    this.dATERANGE,
    this.fLAGNEW,
    this.lASTREFRESHDT,
  });
}

final Map<String, Data> tabData = {
  'Today(T)': Data(
    bUSINESS: '60365',
    dEPOSITS: '50450',
    aVGBUSINESS: '221591',
    aVGDEPOSITS: '162496',
    iNVENTORYPURCHASE: '50450',
    iNVENTORYCONSUMPTION: '221591',
    tOTAL: 162496,
    lASTREFRESHDT: '1 hr ago',
    dATERANGE: '07-Aug-2025',
    fLAG: 'T',
  ),
  'T-1': Data(
    bUSINESS: '59365',
    dEPOSITS: '49450',
    aVGBUSINESS: '211591',
    aVGDEPOSITS: '152496',
    iNVENTORYPURCHASE: '49450',
    iNVENTORYCONSUMPTION: '211591',
    tOTAL: 152496,
    lASTREFRESHDT: '2 hr ago',
    dATERANGE: '06-Aug-2025',
    fLAG: 'T-1',
  ),
  'LM': Data(
    bUSINESS: '70365',
    dEPOSITS: '60450',
    aVGBUSINESS: '321591',
    aVGDEPOSITS: '262496',
    iNVENTORYPURCHASE: '60450',
    iNVENTORYCONSUMPTION: '321591',
    tOTAL: 262496,
    lASTREFRESHDT: '1 day ago',
    dATERANGE: 'Jul-2025',
    fLAG: 'LM',
  ),
  'MTD': Data(
    bUSINESS: '80365',
    dEPOSITS: '70450',
    aVGBUSINESS: '421591',
    aVGDEPOSITS: '362496',
    iNVENTORYPURCHASE: '70450',
    iNVENTORYCONSUMPTION: '421591',
    tOTAL: 362496,
    lASTREFRESHDT: '30 min ago',
    dATERANGE: 'Aug-2025',
    fLAG: 'MTD',
  ),
};
