USE [sql-attractions]
GO

CREATE OR ALTER VIEW supusr.vw_SupUsrInfoDb AS
SELECT
    -- Users
    (SELECT COUNT(*) FROM supusr.UsersDb) AS NrUsers,
    (SELECT COUNT(*) FROM supusr.UsersDb WHERE Seeded = 1) AS NrSeededUsers,
    (SELECT COUNT(*) FROM supusr.UsersDb WHERE Seeded = 0) AS NrUnseededUsers,

    -- Attraction Addresses
    (SELECT COUNT(*) FROM supusr.AttractionAddressesDb) AS NrAttractionAddresses,
    (SELECT COUNT(*) FROM supusr.AttractionAddressesDb WHERE Seeded = 1) AS NrSeededAttractionAddresses,
    (SELECT COUNT(*) FROM supusr.AttractionAddressesDb WHERE Seeded = 0) AS NrUnseededAttractionAddresses,

    -- Attractions
    (SELECT COUNT(*) FROM supusr.AttractionsDb) AS NrAttractions,
    (SELECT COUNT(*) FROM supusr.AttractionsDb WHERE Seeded = 1) AS NrSeededAttractions,
    (SELECT COUNT(*) FROM supusr.AttractionsDb WHERE Seeded = 0) AS NrUnseededAttractions,
    (SELECT COUNT(*) FROM supusr.AttractionsDb WHERE AddressId IS NULL) AS NrAttractionsWithNoAddress,

    -- Categories
    (SELECT COUNT(*) FROM supusr.CategoriesDb) AS NrCategories,
    (SELECT COUNT(*) FROM supusr.CategoriesDb WHERE Seeded = 1) AS NrSeededCategories,
    (SELECT COUNT(*) FROM supusr.CategoriesDb WHERE Seeded = 0) AS NrUnseededCategories,

    -- Reviews
    (SELECT COUNT(*) FROM supusr.ReviewsDb) AS NrReviews,
    (SELECT COUNT(*) FROM supusr.ReviewsDb WHERE Seeded = 1) AS NrSeededReviews,
    (SELECT COUNT(*) FROM supusr.ReviewsDb WHERE Seeded = 0) AS NrUnseededReviews;
GO
CREATE OR ALTER PROCEDURE supusr.sp_ClearDatabase
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        -- Delete data in the correct dependency order
        DELETE FROM supusr.ReviewsDb;
        DELETE FROM supusr.CategoriesDb;
        DELETE FROM supusr.AttractionsDb;
        DELETE FROM supusr.AttractionAddressesDb;
        DELETE FROM supusr.UsersDb;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        -- Roll back if any error occurs
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        -- Re-throw the error with details
        DECLARE
            @ErrorMessage NVARCHAR(4000),
            @ErrorSeverity INT,
            @ErrorState INT;

        SELECT
            @ErrorMessage = ERROR_MESSAGE(),
            @ErrorSeverity = ERROR_SEVERITY(),
            @ErrorState = ERROR_STATE();

        RAISERROR (@ErrorMessage, @ErrorSeverity, @ErrorState);
    END CATCH
END;
GO
CREATE OR ALTER PROCEDURE supusr.sp_ClearSeededDatabase
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        -- Delete data in the correct dependency order
        DELETE FROM supusr.ReviewsDb WHERE Seeded = 1;
        DELETE FROM supusr.CategoriesDb WHERE Seeded = 1;
        DELETE FROM supusr.AttractionsDb WHERE Seeded = 1;
        DELETE FROM supusr.AttractionAddressesDb WHERE Seeded = 1;
        DELETE FROM supusr.UsersDb WHERE Seeded = 1;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        -- Roll back if any error occurs
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        -- Re-throw the error with details
        DECLARE
            @ErrorMessage NVARCHAR(4000),
            @ErrorSeverity INT,
            @ErrorState INT;

        SELECT
            @ErrorMessage = ERROR_MESSAGE(),
            @ErrorSeverity = ERROR_SEVERITY(),
            @ErrorState = ERROR_STATE();

        RAISERROR (@ErrorMessage, @ErrorSeverity, @ErrorState);
    END CATCH
END;
GO
