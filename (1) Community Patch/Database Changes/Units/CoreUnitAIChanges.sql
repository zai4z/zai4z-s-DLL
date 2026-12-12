-- Remove duplicates
DELETE FROM Unit_AITypes
WHERE ROWID NOT IN (
	SELECT MIN(ROWID)
	FROM Unit_AITypes
	GROUP BY UnitType, UnitAIType
);

-- Anti-air fix
DELETE FROM Unit_AITypes WHERE UnitType = 'UNIT_ANTI_AIRCRAFT_GUN' AND UnitAIType = 'UNITAI_CITY_SPECIAL';
DELETE FROM Unit_AITypes WHERE UnitType = 'UNIT_MOBILE_SAM' AND UnitAIType = 'UNITAI_CITY_SPECIAL';

-- UnitAIInfos row order must match the UnitAITypes enum in CvEnums.h.
INSERT INTO UnitAIInfos
	(Type, Description)
VALUES
	('UNITAI_REFUGEE', 'UNITAI_REFUGEE'), -- Refugee units move into non-puppet non-occupied cities
	('UNITAI_MESSIAH', 'UNITAI_MESSIAH'); -- Just attempts to complete trancend mission
