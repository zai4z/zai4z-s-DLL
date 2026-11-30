-- Use Improvement_YieldPerXAdjacentImprovement instead
UPDATE Improvements SET CultureAdjacentSameType = 0 WHERE Type = 'IMPROVEMENT_MOAI';
INSERT INTO Improvement_YieldPerXAdjacentImprovement
	(ImprovementType, OtherImprovementType, YieldType, Yield, NumRequired)
VALUES
	('IMPROVEMENT_MOAI', 'IMPROVEMENT_MOAI', 'YIELD_CULTURE', 1, 1);


INSERT INTO Improvement_TechNukeModifier
	(ImprovementType, TechType, NukeModifier, DomainType)
VALUES
	('IMPROVEMENT_FORT', 'TECH_TELECOM', '-75', "DOMAIN_LAND");

UPDATE Improvements SET DestroyedWhenPillaged = 0, NoHealPillage = 1 WHERE Type = 'IMPROVEMENT_FORT';
