USE OrodentDb;

IF OBJECT_ID(N'[__EFMigrationsHistory]') IS NULL
BEGIN
    CREATE TABLE [__EFMigrationsHistory] (
        [MigrationId] nvarchar(150) NOT NULL,
        [ProductVersion] nvarchar(32) NOT NULL,
        CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
    );
END;
GO

BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE TABLE [AboutContents] (
        [Id] int NOT NULL IDENTITY,
        [AboutImg] nvarchar(max) NOT NULL,
        [AnchorP] nvarchar(max) NOT NULL,
        [FullWidthP] nvarchar(max) NOT NULL,
        [QuoteText] nvarchar(max) NOT NULL,
        [QuoteFooter] nvarchar(max) NOT NULL,
        [QuoteCite] nvarchar(max) NOT NULL,
        [AfterQuoteText] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_AboutContents] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE TABLE [Contacts] (
        [Id] int NOT NULL IDENTITY,
        [PhoneNumber1] nvarchar(20) NOT NULL,
        [PhoneNumber2] nvarchar(20) NOT NULL,
        [Email] nvarchar(50) NOT NULL,
        [Address] nvarchar(100) NOT NULL,
        [MapsUrl] nvarchar(300) NOT NULL,
        CONSTRAINT [PK_Contacts] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE TABLE [Events] (
        [Id] int NOT NULL IDENTITY,
        [StartDate] datetime2 NOT NULL,
        [Location] nvarchar(max) NOT NULL,
        [DressCode] nvarchar(max) NOT NULL,
        [Title] nvarchar(max) NOT NULL,
        [SubTitle] nvarchar(max) NOT NULL,
        [Summary] nvarchar(max) NOT NULL,
        [ThumbnailUrl] nvarchar(max) NOT NULL,
        [MainImgUrl] nvarchar(max) NOT NULL,
        [VideoUrl] nvarchar(max) NULL,
        [PublicationDate] datetime2 NOT NULL,
        CONSTRAINT [PK_Events] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE TABLE [HomeContents] (
        [Id] int NOT NULL IDENTITY,
        [HeroBackground] nvarchar(500) NOT NULL,
        [HeroTitle] nvarchar(200) NOT NULL,
        [HeroSubtitle] nvarchar(300) NOT NULL,
        [AboutText] TEXT NOT NULL,
        [AboutLinkText] nvarchar(100) NOT NULL,
        [AboutLinkUrl] nvarchar(300) NOT NULL,
        [Card1Title] nvarchar(100) NOT NULL,
        [Card1Text] nvarchar(500) NOT NULL,
        [Card1Link] nvarchar(300) NOT NULL,
        [Card2Title] nvarchar(100) NOT NULL,
        [Card2Text] nvarchar(500) NOT NULL,
        [Card2Link] nvarchar(300) NOT NULL,
        [Card3Title] nvarchar(100) NOT NULL,
        [Card3Text] nvarchar(500) NOT NULL,
        [Card3Link] nvarchar(300) NOT NULL,
        [VideoThumbnail] nvarchar(500) NOT NULL,
        [VideoUrl] nvarchar(500) NOT NULL,
        [VideoSectionTitle] nvarchar(200) NOT NULL,
        [VideoSectionText] nvarchar(max) NOT NULL,
        [Point1Title] nvarchar(100) NOT NULL,
        [Point1Text] nvarchar(500) NOT NULL,
        [Point2Title] nvarchar(100) NOT NULL,
        [Point2Text] nvarchar(500) NOT NULL,
        [Point3Title] nvarchar(100) NOT NULL,
        [Point3Text] nvarchar(500) NOT NULL,
        [StatDoctors] int NOT NULL,
        [StatNurses] int NOT NULL,
        [StatPatients] int NOT NULL,
        CONSTRAINT [PK_HomeContents] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE TABLE [Infirmiers] (
        [Id] int NOT NULL IDENTITY,
        [Department] nvarchar(max) NOT NULL,
        [FullName] nvarchar(max) NOT NULL,
        [Title] nvarchar(max) NOT NULL,
        [Gender] int NOT NULL,
        [FacebookLink] nvarchar(max) NULL,
        [InstagramLink] nvarchar(max) NULL,
        [LinkedInLink] nvarchar(max) NULL,
        [ProfileImageUrl] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_Infirmiers] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE TABLE [News] (
        [Id] int NOT NULL IDENTITY,
        [Description] nvarchar(max) NOT NULL,
        [Title] nvarchar(max) NOT NULL,
        [SubTitle] nvarchar(max) NOT NULL,
        [Summary] nvarchar(max) NOT NULL,
        [ThumbnailUrl] nvarchar(max) NOT NULL,
        [MainImgUrl] nvarchar(max) NOT NULL,
        [VideoUrl] nvarchar(max) NULL,
        [PublicationDate] datetime2 NOT NULL,
        CONSTRAINT [PK_News] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE TABLE [Praticiens] (
        [Id] int NOT NULL IDENTITY,
        [Speciality] nvarchar(max) NOT NULL,
        [FullName] nvarchar(max) NOT NULL,
        [Title] nvarchar(max) NOT NULL,
        [Gender] int NOT NULL,
        [FacebookLink] nvarchar(max) NULL,
        [InstagramLink] nvarchar(max) NULL,
        [LinkedInLink] nvarchar(max) NULL,
        [ProfileImageUrl] nvarchar(max) NOT NULL,
        CONSTRAINT [PK_Praticiens] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE TABLE [Services] (
        [Id] int NOT NULL IDENTITY,
        [FaClass] nvarchar(max) NOT NULL,
        [galleryUrls] nvarchar(max) NOT NULL,
        [Title] nvarchar(max) NOT NULL,
        [SubTitle] nvarchar(max) NOT NULL,
        [Summary] nvarchar(max) NOT NULL,
        [ThumbnailUrl] nvarchar(max) NOT NULL,
        [VideoUrl] nvarchar(max) NULL,
        CONSTRAINT [PK_Services] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE TABLE [Trends] (
        [Id] int NOT NULL IDENTITY,
        [HeaderText] nvarchar(max) NOT NULL,
        [FlottableText] nvarchar(max) NOT NULL,
        [Title] nvarchar(max) NOT NULL,
        [SubTitle] nvarchar(max) NOT NULL,
        [Summary] nvarchar(max) NOT NULL,
        [ThumbnailUrl] nvarchar(max) NOT NULL,
        [MainImgUrl] nvarchar(max) NOT NULL,
        [VideoUrl] nvarchar(max) NULL,
        [PublicationDate] datetime2 NOT NULL,
        CONSTRAINT [PK_Trends] PRIMARY KEY ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE TABLE [Faq] (
        [Id] int NOT NULL IDENTITY,
        [Question] nvarchar(max) NOT NULL,
        [Answer] nvarchar(max) NOT NULL,
        [AboutContentId] int NOT NULL,
        CONSTRAINT [PK_Faq] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Faq_AboutContents_AboutContentId] FOREIGN KEY ([AboutContentId]) REFERENCES [AboutContents] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE TABLE [ContactsContents] (
        [Id] int NOT NULL IDENTITY,
        [GeneralInfosId] int NOT NULL,
        CONSTRAINT [PK_ContactsContents] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_ContactsContents_Contacts_GeneralInfosId] FOREIGN KEY ([GeneralInfosId]) REFERENCES [Contacts] ([Id]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE TABLE [Appointments] (
        [Id] int NOT NULL IDENTITY,
        [Name] nvarchar(max) NOT NULL,
        [Email] nvarchar(max) NOT NULL,
        [Phone] nvarchar(max) NOT NULL,
        [Date] datetime2 NOT NULL,
        [ServiceId] int NULL,
        [DoctorId] int NULL,
        [Message] nvarchar(max) NULL,
        [CreatedAt] datetime2 NOT NULL,
        [IsConfirmed] bit NOT NULL,
        CONSTRAINT [PK_Appointments] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_Appointments_Praticiens_DoctorId] FOREIGN KEY ([DoctorId]) REFERENCES [Praticiens] ([Id]),
        CONSTRAINT [FK_Appointments_Services_ServiceId] FOREIGN KEY ([ServiceId]) REFERENCES [Services] ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE TABLE [DetailsParagraphs] (
        [Id] int NOT NULL IDENTITY,
        [Title] nvarchar(max) NOT NULL,
        [Content] nvarchar(max) NOT NULL,
        [AnchorImgUrl] nvarchar(max) NOT NULL,
        [ServiceId] int NULL,
        [NewsId] int NULL,
        [TrendId] int NULL,
        [EventId] int NULL,
        CONSTRAINT [PK_DetailsParagraphs] PRIMARY KEY ([Id]),
        CONSTRAINT [FK_DetailsParagraphs_Events_EventId] FOREIGN KEY ([EventId]) REFERENCES [Events] ([Id]),
        CONSTRAINT [FK_DetailsParagraphs_News_NewsId] FOREIGN KEY ([NewsId]) REFERENCES [News] ([Id]),
        CONSTRAINT [FK_DetailsParagraphs_Services_ServiceId] FOREIGN KEY ([ServiceId]) REFERENCES [Services] ([Id]),
        CONSTRAINT [FK_DetailsParagraphs_Trends_TrendId] FOREIGN KEY ([TrendId]) REFERENCES [Trends] ([Id])
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AboutImg', N'AfterQuoteText', N'AnchorP', N'FullWidthP', N'QuoteCite', N'QuoteFooter', N'QuoteText') AND [object_id] = OBJECT_ID(N'[AboutContents]'))
        SET IDENTITY_INSERT [AboutContents] ON;
    EXEC(N'INSERT INTO [AboutContents] ([Id], [AboutImg], [AfterQuoteText], [AnchorP], [FullWidthP], [QuoteCite], [QuoteFooter], [QuoteText])
    VALUES (1, N''/img/about/about-bg.jpg'', N'''', CONCAT(CAST(N''    Né d''''une passion pour l''''art dentaire et d''''une profonde volonté de transformer la santé bucco-dentaire au Mali, le Cabinet Dentaire ORODENT a ouvert ses portes en février 2023 à Bamako, dans le quartier paisible de Baco Djicoroni Golf. Depuis sa création, il s''''impose comme une référence en matière de soins dentaires modernes, alliant rigueur scientifique, innovation technologique et chaleur humaine.<br>'' AS nvarchar(max)), nchar(13), nchar(10), N''    le <strong>Dr Doumbia MAMA</strong>, fondateur et directeur du cabinet, a conçu ORODENT comme un lieu où chaque sourire compte, où chaque patient est accueilli avec bienveillance et traité avec le plus haut niveau de professionnalisme. Pour lui, la dentisterie ne se limite pas à soigner les dents : c''''est un art du bien-être, une mission qui vise à redonner confiance et à préserver la santé dans sa globalité.<br>''), CONCAT(CAST(N''    Chez <strong>OroDent</strong>, nous croyons profondément que le sourire est le reflet du bonheur et de la confiance en soi. C''''est pourquoi chaque soin est pensé dans une approche globale qui associe l''''expertise médicale, la précision technologique et l''''écoute attentive du patient. Dès votre arrivée, vous êtes accueilli dans un cadre apaisant, lumineux et propre, conçu pour réduire toute appréhension. L''''équipe, composée de praticiens qualifiés et de personnel attentionné, s''''assure que chaque visite soit une expérience agréable et rassurante.<br>'' AS nvarchar(max)), nchar(13), nchar(10), N''    Le cabinet se distingue par ses installations modernes et son équipement de dernière génération, permettant des diagnostics rapides et des traitements efficaces. Nous disposons de salles de soins climatisées et parfaitement équipées, d''''un service de radiologie numérique de haute précision, ainsi que d''''un bloc de stérilisation respectant scrupuleusement les normes internationales d''''hygiène. Tout a été pensé pour garantir la sécurité, le confort et la qualité des soins. L''''environnement du cabinet reflète l''''esprit d''''OroDent : un espace professionnel, accueillant et à la pointe du progrès médical.<br>'', nchar(13), nchar(10), N''    Le <strong>Cabinet Dentaire ORODENT</strong> offre une large gamme de services couvrant tous les besoins bucco-dentaires : soins préventifs, dentisterie esthétique, prothèses, implants, blanchiment dentaire, traitements conservateurs et urgences. Chaque soin est réalisé avec minutie, en privilégiant des techniques modernes et des matériaux de qualité. La précision, la durabilité et l''''esthétique sont au centre de chaque intervention, car nous croyons que la santé et la beauté du sourire vont de pair;<br>'', nchar(13), nchar(10), N''    La technologie occupe une place centrale dans notre approche. ORODENT investit continuellement dans des équipements de pointe afin d''''améliorer la qualité des diagnostics et le confort des traitements. Cette volonté d''''innovation s''''accompagne d''''un engagement constant envers la formation continue de notre personnel médical, garantissant une maîtrise des techniques les plus récentes de la dentisterie contemporaine.<br>'', nchar(13), nchar(10), N''    Mais au-delà de la technologie, c''''est l''''aspect humain qui distingue vraiment notre cabinet. Nous savons que la peur du dentiste est encore présente chez de nombreux patients, c''''est pourquoi nous avons créé un espace où règnent la sérénité, la patience et la confiance. Chaque membre de l''''équipe met un point d''''honneur à accompagner les patients à chaque étape, à les rassurer et à leur offrir un suivi attentif et personnalisé.''), N''Fondateur et Directeur du Cabinet Dentaire ORODENT'', N''Dr Mama Doumbia'', CONCAT(CAST(N''    Lorsque j''''ai créé <strong>ORODENT</strong>, mon ambition était de bâtir un espace où l''''excellence médicale rencontre l''''humanité. La santé bucco-dentaire est trop souvent négligée, alors qu''''elle est au cœur du bien-être général. J''''ai voulu faire d''''ORODENT un lieu où chaque patient se sent écouté, compris et respecté.<br>'' AS nvarchar(max)), nchar(13), nchar(10), N''    J''''ai toujours été convaincu qu''''un sourire retrouvé peut transformer une vie. C''''est pourquoi mon équipe et moi travaillons chaque jour avec passion pour offrir des soins qui redonnent confiance, apaisent la douleur et subliment le sourire.<br>'', nchar(13), nchar(10), N''    ORODENT n''''est pas seulement un cabinet dentaire, c''''est une famille de professionnels engagés à faire de chaque visite une expérience positive. Nous continuerons à investir dans la technologie, la formation et l''''humain, afin de maintenir la promesse qui fonde notre identité : celle de faire du sourire un symbole de santé, de beauté et de bonheur.<br>''))');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AboutImg', N'AfterQuoteText', N'AnchorP', N'FullWidthP', N'QuoteCite', N'QuoteFooter', N'QuoteText') AND [object_id] = OBJECT_ID(N'[AboutContents]'))
        SET IDENTITY_INSERT [AboutContents] OFF;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'Address', N'Email', N'MapsUrl', N'PhoneNumber1', N'PhoneNumber2') AND [object_id] = OBJECT_ID(N'[Contacts]'))
        SET IDENTITY_INSERT [Contacts] ON;
    EXEC(N'INSERT INTO [Contacts] ([Id], [Address], [Email], [MapsUrl], [PhoneNumber1], [PhoneNumber2])
    VALUES (1, N''Bamako-Mali Baco Djicoroni Golf rue 612 porte 889'', N''cabinetdentaireorodent@gmail.com'', N''https://www.google.com/maps/embed?pb=!1m14!1m8!1m3!1d15575.187624399881!2d-8.027637!3d12.5956327!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0xe51cd0314ba12d9%3A0x1f9d257e396cce4e!2sCabinet%20Dentaire%20Orodent%20Bamako!5e0!3m2!1sfr!2sml!4v1703006600053!5m2!1sfr!2sml'', N''+223 77 27 28 61'', N''+223 44 51 61 85'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'Address', N'Email', N'MapsUrl', N'PhoneNumber1', N'PhoneNumber2') AND [object_id] = OBJECT_ID(N'[Contacts]'))
        SET IDENTITY_INSERT [Contacts] OFF;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'DressCode', N'Location', N'MainImgUrl', N'PublicationDate', N'StartDate', N'SubTitle', N'Summary', N'ThumbnailUrl', N'Title', N'VideoUrl') AND [object_id] = OBJECT_ID(N'[Events]'))
        SET IDENTITY_INSERT [Events] ON;
    EXEC(N'INSERT INTO [Events] ([Id], [DressCode], [Location], [MainImgUrl], [PublicationDate], [StartDate], [SubTitle], [Summary], [ThumbnailUrl], [Title], [VideoUrl])
    VALUES (1, N''Tenue décontractée'', N''Quartier Baco-Djicoroni, Bamako'', N''/img/default-events.jpg'', ''2025-04-10T00:00:00.0000000'', ''2025-04-10T00:00:00.0000000'', N'''', N''Orodent a organisé une journée de sensibilisation à l’hygiène bucco-dentaire, avec dépistage et conseils offerts à plus de 150 participants à Bamako.'', N''/img/default-events.jpg'', N''Campagne gratuite de dépistage bucco-dentaire'', NULL),
    (2, N''Tenue conforme'', N''Cabinet Orodent, Bamako'', N''/img/default-events.jpg'', ''2025-06-25T00:00:00.0000000'', ''2025-06-25T00:00:00.0000000'', N'''', N''Nos dentistes ont animé une session de formation sur les nouvelles techniques d’alignement dentaire numérique.'', N''/img/default-events.jpg'', N''Atelier de formation en orthodontie'', NULL)');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'DressCode', N'Location', N'MainImgUrl', N'PublicationDate', N'StartDate', N'SubTitle', N'Summary', N'ThumbnailUrl', N'Title', N'VideoUrl') AND [object_id] = OBJECT_ID(N'[Events]'))
        SET IDENTITY_INSERT [Events] OFF;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AboutLinkText', N'AboutLinkUrl', N'AboutText', N'Card1Link', N'Card1Text', N'Card1Title', N'Card2Link', N'Card2Text', N'Card2Title', N'Card3Link', N'Card3Text', N'Card3Title', N'HeroBackground', N'HeroSubtitle', N'HeroTitle', N'Point1Text', N'Point1Title', N'Point2Text', N'Point2Title', N'Point3Text', N'Point3Title', N'StatDoctors', N'StatNurses', N'StatPatients', N'VideoSectionText', N'VideoSectionTitle', N'VideoThumbnail', N'VideoUrl') AND [object_id] = OBJECT_ID(N'[HomeContents]'))
        SET IDENTITY_INSERT [HomeContents] ON;
    EXEC(N'INSERT INTO [HomeContents] ([Id], [AboutLinkText], [AboutLinkUrl], [AboutText], [Card1Link], [Card1Text], [Card1Title], [Card2Link], [Card2Text], [Card2Title], [Card3Link], [Card3Text], [Card3Title], [HeroBackground], [HeroSubtitle], [HeroTitle], [Point1Text], [Point1Title], [Point2Text], [Point2Title], [Point3Text], [Point3Title], [StatDoctors], [StatNurses], [StatPatients], [VideoSectionText], [VideoSectionTitle], [VideoThumbnail], [VideoUrl])
    VALUES (1, N''En Savoir Plus'', N''/About'', ''Bienvenue chez OroDent, cabinet dentaire moderne fondé en 2023, où technologie de pointe et approche humaine se rencontrent pour sublimer chaque sourire. Notre équipe dévouée offre des soins personnalisés dans une ambiance apaisante et professionnelle. Votre sourire est notre priorité, notre engagement : la perfection souriante.'', N''/Services'', N''Soins dentaires haut de gamme, innovants et personnalisés pour répondre à tous vos besoins.'', N''Services Premium'', N''/Team'', N''Professionnels expérimentés, formés aux dernières techniques pour des résultats optimaux.'', N''Équipe qualifiée'', N''/Contacts'', N''Un espace chaleureux et moderne pour une expérience dentaire agréable et rassurante.'', N''Environnement convivial'', N''/img/hero-bg.jpg'', N''Votre Sourire, Notre Priorité'', N''Bienvenue chez ORODENT'', N''Nous vous offrons une garantie de satisfaction à 100%. Votre sourire est notre priorité, et nous nous engageons à vous accompagner jusqu’à l’obtention du résultat souhaité.'', N''Satisfaction garantie'', N''Ce produit est exclusivement disponible au Mali. Bénéficiez d’une technologie de pointe, adaptée à vos besoins, et d’un suivi personnalisé par nos experts locaux.'', N''Exclusivité au Mali'', N''Nos aligneurs sont quasi invisibles et conçus pour un port confortable au quotidien. Vous pouvez les porter en toute confiance, sans gêne ni irritation.'', N''Discrétion et confort'', 8, 8, 2000, N''Découvrez notre solution révolutionnaire pour un sourire parfait : l''''aligneur dentaire transparent. Conçu pour corriger en douceur et discrètement les imperfections dentaires, cet aligneur allie efficacité, confort et esthétique. Fabriqué sur mesure, il s’adapte parfaitement à votre style de vie.'', N''Aligneur Dentaire Transparent'', N''/img/annonce.png'', N''https://youtu.be/cMfS5jDksUs'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AboutLinkText', N'AboutLinkUrl', N'AboutText', N'Card1Link', N'Card1Text', N'Card1Title', N'Card2Link', N'Card2Text', N'Card2Title', N'Card3Link', N'Card3Text', N'Card3Title', N'HeroBackground', N'HeroSubtitle', N'HeroTitle', N'Point1Text', N'Point1Title', N'Point2Text', N'Point2Title', N'Point3Text', N'Point3Title', N'StatDoctors', N'StatNurses', N'StatPatients', N'VideoSectionText', N'VideoSectionTitle', N'VideoThumbnail', N'VideoUrl') AND [object_id] = OBJECT_ID(N'[HomeContents]'))
        SET IDENTITY_INSERT [HomeContents] OFF;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'Department', N'FacebookLink', N'FullName', N'Gender', N'InstagramLink', N'LinkedInLink', N'ProfileImageUrl', N'Title') AND [object_id] = OBJECT_ID(N'[Infirmiers]'))
        SET IDENTITY_INSERT [Infirmiers] ON;
    EXEC(N'INSERT INTO [Infirmiers] ([Id], [Department], [FacebookLink], [FullName], [Gender], [InstagramLink], [LinkedInLink], [ProfileImageUrl], [Title])
    VALUES (1, N''Main'', N'''', N''Hotte Sany'', 1, N'''', N'''', N''/img/team/doctor_feminin_default.png'', N''Mme'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'Department', N'FacebookLink', N'FullName', N'Gender', N'InstagramLink', N'LinkedInLink', N'ProfileImageUrl', N'Title') AND [object_id] = OBJECT_ID(N'[Infirmiers]'))
        SET IDENTITY_INSERT [Infirmiers] OFF;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'Description', N'MainImgUrl', N'PublicationDate', N'SubTitle', N'Summary', N'ThumbnailUrl', N'Title', N'VideoUrl') AND [object_id] = OBJECT_ID(N'[News]'))
        SET IDENTITY_INSERT [News] ON;
    EXEC(N'INSERT INTO [News] ([Id], [Description], [MainImgUrl], [PublicationDate], [SubTitle], [Summary], [ThumbnailUrl], [Title], [VideoUrl])
    VALUES (1, N''La nouvelle salle est équipée des dernières technologies en imagerie 3D et en gestion de la douleur.'', N''/img/default-news.jpg'', ''2025-03-05T00:00:00.0000000'', N'''', N''Nous avons inauguré une nouvelle salle de soins entièrement équipée pour mieux accueillir nos patients.'', N''/img/default-news.jpg'', N''Extension du cabinet'', NULL),
    (2, N''Le Dr. Diarra apporte 12 ans d’expérience en pose d’implants et en chirurgie maxillo-faciale.'', N''/img/default-news.jpg'', ''2025-05-22T00:00:00.0000000'', N'''', N''Bienvenue au Dr. Diarra, chirurgien-dentiste spécialisé en implantologie.'', N''/img/default-news.jpg'', N''Recrutement d’un nouveau spécialiste'', NULL),
    (3, N''Cette certification garantit des processus rigoureux, une traçabilité complète et une satisfaction patient optimale.'', N''/img/default-news.jpg'', ''2025-09-01T00:00:00.0000000'', N'''', N''Orodent est désormais certifié ISO 9001 pour la qualité de ses soins et la gestion de ses services.'', N''/img/default-news.jpg'', N''Certification ISO obtenue'', NULL)');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'Description', N'MainImgUrl', N'PublicationDate', N'SubTitle', N'Summary', N'ThumbnailUrl', N'Title', N'VideoUrl') AND [object_id] = OBJECT_ID(N'[News]'))
        SET IDENTITY_INSERT [News] OFF;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'FacebookLink', N'FullName', N'Gender', N'InstagramLink', N'LinkedInLink', N'ProfileImageUrl', N'Speciality', N'Title') AND [object_id] = OBJECT_ID(N'[Praticiens]'))
        SET IDENTITY_INSERT [Praticiens] ON;
    EXEC(N'INSERT INTO [Praticiens] ([Id], [FacebookLink], [FullName], [Gender], [InstagramLink], [LinkedInLink], [ProfileImageUrl], [Speciality], [Title])
    VALUES (1, N'''', N''Doumbia Mama'', 0, N'''', N'''', N''/img/team/doctor_masculin_default.png'', N''Chirurgien Dentiste'', N''Dr'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'FacebookLink', N'FullName', N'Gender', N'InstagramLink', N'LinkedInLink', N'ProfileImageUrl', N'Speciality', N'Title') AND [object_id] = OBJECT_ID(N'[Praticiens]'))
        SET IDENTITY_INSERT [Praticiens] OFF;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'FaClass', N'SubTitle', N'Summary', N'ThumbnailUrl', N'Title', N'VideoUrl', N'galleryUrls') AND [object_id] = OBJECT_ID(N'[Services]'))
        SET IDENTITY_INSERT [Services] ON;
    EXEC(N'INSERT INTO [Services] ([Id], [FaClass], [SubTitle], [Summary], [ThumbnailUrl], [Title], [VideoUrl], [galleryUrls])
    VALUES (1, N''fas fa-smile-beam'', N''Pour un sourire harmonieux et naturel'', N''La dentisterie esthétique permet d’obtenir un sourire éblouissant et une bouche éclatante de santé. Dr. DOUMBIA et son équipe peuvent corriger une multitude de problèmes liés à l’esthétique dentaire, tels que les dents tachées, mal alignées ou ébréchées, pour vous offrir un sourire harmonieux et naturel.'', N''/img/no-image.jpg'', N''Esthétique Dentaire'', N''https://youtu.be/example-esthetique'', N''["/img/no-image.jpg","/img/no-image.jpg"]''),
    (2, N''fas fa-tooth'', N''Redonnez éclat à vos dents'', N''Plusieurs facteurs, comme le café, le tabac ou le vieillissement, peuvent modifier la couleur et l’éclat de vos dents. Peu coûteux et rapide, le blanchiment dentaire professionnel permet de redonner à vos dents leur pureté et leur brillance d’origine, tout en respectant leur sensibilité.'', N''/img/no-image.jpg'', N''Blanchiment Dentaire'', NULL, N''["/img/no-image.jpg","/img/no-image.jpg"]''),
    (3, N''fas fa-crown'', N''Protection et fonctionnalité restaurées'', N''Un peu comme un chapeau qui recouvre la dent, la couronne permet de la protéger et de lui redonner sa force et sa fonctionnalité. Confectionnée en clinique, elle est généralement faite de céramique ou de zircon, des matériaux durables et esthétiques qui s’intègrent parfaitement à votre sourire.'', N''/img/no-image.jpg'', N''Couronne Dentaire'', N''https://youtu.be/example-couronne'', N''["/img/no-image.jpg","/img/no-image.jpg"]''),
    (4, N''fas fa-teeth'', N''Solution durable pour dents manquantes'', N''L’implant dentaire est une racine dentaire artificielle en titane qui sert à remplacer une dent manquante. C’est une solution durable qui permet de retrouver le confort, la fonctionnalité et l’esthétique d’une dent naturelle, tout en préservant la structure osseuse de votre mâchoire.'', N''/img/no-image.jpg'', N''Implants Dentaires'', NULL, N''["/img/no-image.jpg","/img/no-image.jpg"]''),
    (5, N''fas fa-teeth-open'', N''Soins préventifs et curatifs'', N''L’examen de routine occupe une place centrale dans le maintien d’une bonne santé bucco-dentaire. Lors de ces visites, votre dentiste vérifie l’état de vos dents, de vos gencives et de votre bouche, et peut détecter précocement des problèmes comme les caries, les maladies parodontales ou d’autres affections.'', N''/img/no-image.jpg'', N''Dentisterie Générale'', N''https://youtu.be/example-general'', N''["/img/no-image.jpg","/img/no-image.jpg"]''),
    (6, N''fas fa-toothbrush'', N''Remplacement personnalisé des dents'', N''Les prothèses dentaires amovibles sont des appareils conçus pour remplacer une ou plusieurs dents manquantes (prothèses partielles) ou toutes les dents d’une mâchoire (prothèses complètes). Elles sont personnalisées pour s’adapter parfaitement à votre bouche et restaurer votre capacité à manger, parler et sourire avec confiance.'', N''/img/no-image.jpg'', N''Restauration Prothétique'', NULL, N''["/img/no-image.jpg","/img/no-image.jpg"]'')');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'FaClass', N'SubTitle', N'Summary', N'ThumbnailUrl', N'Title', N'VideoUrl', N'galleryUrls') AND [object_id] = OBJECT_ID(N'[Services]'))
        SET IDENTITY_INSERT [Services] OFF;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'FlottableText', N'HeaderText', N'MainImgUrl', N'PublicationDate', N'SubTitle', N'Summary', N'ThumbnailUrl', N'Title', N'VideoUrl') AND [object_id] = OBJECT_ID(N'[Trends]'))
        SET IDENTITY_INSERT [Trends] ON;
    EXEC(N'INSERT INTO [Trends] ([Id], [FlottableText], [HeaderText], [MainImgUrl], [PublicationDate], [SubTitle], [Summary], [ThumbnailUrl], [Title], [VideoUrl])
    VALUES (1, N''Confort maximal • Esthétique parfaite • Résultats rapides'', N''Innovation en orthodontie invisible'', N''/img/default-trends.png'', ''2025-10-21T00:00:00.0000000'', N'''', N''Découvrez nos aligneurs invisibles de dernière génération : confortables, esthétiques et efficaces pour un sourire parfait sans contraintes.'', N''/img/default-trends.png'', N''Nouveaux Aligneurs Transparents'', NULL),
    (2, N''Sans douleur • Résultat immédiat • Longue durée'', N''Sourire éclatant en 1h'', N''/img/default-trends.png'', ''2025-10-11T00:00:00.0000000'', N'''', N''Notre nouvelle technologie LED garantit un blanchiment durable et sans douleur en une seule séance.'', N''/img/default-trends.png'', N''Blanchiment professionnel nouvelle génération'', NULL),
    (3, N''Stérilisation autoclave • Traçabilité • Normes ISO'', N''Hygiène certifiée'', N''/img/default-trends.png'', ''2025-10-01T00:00:00.0000000'', N'''', N''Le cabinet s’équipe de systèmes de stérilisation dernière génération pour une sécurité et une hygiène irréprochables.'', N''/img/default-trends.png'', N''Nouvelles technologies de stérilisation'', NULL)');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'FlottableText', N'HeaderText', N'MainImgUrl', N'PublicationDate', N'SubTitle', N'Summary', N'ThumbnailUrl', N'Title', N'VideoUrl') AND [object_id] = OBJECT_ID(N'[Trends]'))
        SET IDENTITY_INSERT [Trends] OFF;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'GeneralInfosId') AND [object_id] = OBJECT_ID(N'[ContactsContents]'))
        SET IDENTITY_INSERT [ContactsContents] ON;
    EXEC(N'INSERT INTO [ContactsContents] ([Id], [GeneralInfosId])
    VALUES (1, 1)');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'GeneralInfosId') AND [object_id] = OBJECT_ID(N'[ContactsContents]'))
        SET IDENTITY_INSERT [ContactsContents] OFF;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AnchorImgUrl', N'Content', N'EventId', N'NewsId', N'ServiceId', N'Title', N'TrendId') AND [object_id] = OBJECT_ID(N'[DetailsParagraphs]'))
        SET IDENTITY_INSERT [DetailsParagraphs] ON;
    EXEC(N'INSERT INTO [DetailsParagraphs] ([Id], [AnchorImgUrl], [Content], [EventId], [NewsId], [ServiceId], [Title], [TrendId])
    VALUES (1, N'''', N''L''''esthétique dentaire ne se limite pas à améliorer l''''apparence de votre sourire. Elle joue également un rôle clé dans l’amélioration de votre confiance en vous et de votre bien-être général. En corrigeant des imperfections comme les dents tachées, mal alignées ou ébréchées, nous pouvons non seulement embellir votre sourire, mais aussi renforcer la santé de vos dents et de vos gencives. Un sourire harmonieux peut transformer votre image et votre interaction avec les autres, tout en vous offrant une meilleure santé bucco-dentaire à long terme.'', NULL, NULL, 1, N''Pourquoi choisir l''''esthétique dentaire ?'', NULL),
    (2, N'''', N''Nous utilisons des techniques avancées en dentisterie esthétique pour garantir des résultats naturels et durables. Parmi ces techniques, on retrouve le facettage, qui permet de corriger la forme et la couleur des dents, le blanchiment professionnel pour un éclat retrouvé, et les restaurations en céramique pour des dents solides et esthétiques. Chaque traitement est personnalisé en fonction de vos besoins et de vos attentes, pour un résultat qui vous ressemble et qui dure dans le temps.'', NULL, NULL, 1, N''Nos techniques modernes'', NULL),
    (3, N'''', N''Un sourire éclatant peut avoir un impact significatif sur votre vie quotidienne. Que ce soit pour des raisons professionnelles, sociales ou personnelles, un sourire harmonieux et sain peut ouvrir des portes et renforcer votre estime de soi. Nos traitements esthétiques sont conçus pour vous offrir un sourire dont vous serez fier, tout en préservant la santé de vos dents et de vos gencives. Nous travaillons avec vous pour comprendre vos objectifs et vous proposer des solutions adaptées à votre style de vie.'', NULL, NULL, 1, N''Un sourire qui change tout'', NULL),
    (4, N'''', N''Le blanchiment dentaire professionnel offre des avantages que les kits vendus en magasin ne peuvent égaler. Non seulement il est plus sûr et plus efficace, mais il est également adapté à la sensibilité de vos dents. Contrairement aux produits en ...(truncated 10652 characters)...our apporter les ajustements nécessaires. Avec des soins appropriés, vos prothèses peuvent durer de nombreuses années, vous offrant un sourire fonctionnel et esthétique.'', NULL, NULL, 6, N''Avantages du blanchiment professionnel'', NULL),
    (19, N'''', N''Les aligneurs transparents offrent un confort inégalé par rapport aux appareils orthodontiques traditionnels. Ils sont amovibles, ce qui facilite l''''hygiène bucco-dentaire et permet de manger sans restrictions. De plus, leur discrétion les rend idéaux pour les adultes et les adolescents soucieux de leur apparence.'', NULL, NULL, NULL, N''Avantages des aligneurs transparents'', 1),
    (20, N'''', N''Le traitement commence par une consultation où nous évaluons votre sourire. Ensuite, des impressions numériques sont prises pour créer des aligneurs sur mesure. Vous changez d''''aligneurs toutes les deux semaines, avec des visites de suivi pour monitorer les progrès.'', NULL, NULL, NULL, N''Processus de traitement'', 1),
    (21, N'''', N''La plupart des patients voient des améliorations visibles en quelques mois, avec un traitement complet durent généralement de 6 à 18 mois. Les résultats sont durables, à condition de porter un dispositif de rétention après le traitement.'', NULL, NULL, NULL, N''Résultats attendus'', 1),
    (22, N'''', N''Notre système de blanchiment utilise la lumière LED bleue pour activer le gel blanchissant, accélérant le processus tout en minimisant la sensibilité. Cette technologie permet d''''obtenir jusqu''''à 8 teintes plus claires en une seule séance.'', NULL, NULL, NULL, N''Technologie LED innovante'', 2),
    (23, N'''', N''Avant le blanchiment, un nettoyage professionnel est effectué. Après, nous recommandons d''''éviter les aliments colorants pendant 48 heures et d''''utiliser des produits d''''entretien spécifiques pour prolonger les résultats.'', NULL, NULL, NULL, N''Préparation et soins post-traitement'', 2),
    (24, N'''', N''Contrairement aux méthodes maison, notre blanchiment est supervisé par des professionnels, assurant une application sûre et des résultats optimaux sans endommager l''''émail.'', NULL, NULL, NULL, N''Sécurité et efficacité'', 2),
    (25, N'''', N''Nous utilisons des autoclaves de classe B, les plus performants, qui éliminent tous les micro-organismes, y compris les spores, pour une stérilisation complète des instruments.'', NULL, NULL, NULL, N''Systèmes de stérilisation avancés'', 3),
    (26, N'''', N''Chaque salle de traitement est équipée de systèmes de filtration d''''air HEPA et de surfaces antimicrobiennes. Nous suivons des protocoles stricts de désinfection entre chaque patient.'', NULL, NULL, NULL, N''Protocoles d''''hygiène renforcés'', 3),
    (27, N'''', N''Ces technologies garantissent une réduction maximale des risques d''''infection, offrant une tranquillité d''''esprit totale lors de vos visites au cabinet.'', NULL, NULL, NULL, N''Avantages pour les patients'', 3),
    (28, N'''', N''La nouvelle salle mesure 50m² et inclut des équipements de pointe comme un scanner intra-oral 3D et des fauteuils ergonomiques pour un confort optimal.'', NULL, 1, NULL, N''Détails de l''''extension'', NULL),
    (29, N'''', N''Cette extension nous permet d''''augmenter notre capacité d''''accueil de 30%, réduisant les temps d''''attente et offrant plus de flexibilité pour les rendez-vous urgents.'', NULL, 1, NULL, N''Impact sur les services'', NULL),
    (30, N'''', N''Diplômé de l''''Université de Bamako, le Dr. Diarra a complété sa formation en implantologie à Paris et a pratiqué dans plusieurs cliniques renommées en Europe.'', NULL, 2, NULL, N''Parcours du Dr. Diarra'', NULL),
    (31, N'''', N''Son expertise en implantologie guidée par ordinateur permettra d''''offrir des traitements plus précis et moins invasifs à nos patients.'', NULL, 2, NULL, N''Spécialités apportées'', NULL),
    (32, N'''', N''Après un audit rigoureux de 6 mois, nous avons obtenu la certification ISO 9001, démontrant notre engagement envers la qualité et l''''amélioration continue.'', NULL, 3, NULL, N''Processus de certification'', NULL),
    (33, N'''', N''Cette certification assure des standards élevés en matière de soins, de gestion des rendez-vous et de suivi post-traitement, pour une expérience patient optimale.'', NULL, 3, NULL, N''Bénéfices pour les patients'', NULL),
    (34, N''/img/no-image.jpg'', N''Amélioration du sourire avec des techniques modernes.'', NULL, NULL, 1, N''Avantages Esthétiques'', NULL),
    (35, N''/img/no-image.jpg'', N''Étapes détaillées pour un résultat optimal.'', NULL, NULL, 1, N''Procédure'', NULL),
    (36, N''/img/no-image.jpg'', N''Techniques professionnelles sans douleur.'', NULL, NULL, 2, N''Méthodes de Blanchiment'', NULL),
    (37, N''/img/no-image.jpg'', N''Conseils pour maintenir l''''éclat.'', NULL, NULL, 2, N''Entretien Post-Traitement'', NULL),
    (38, N''/img/no-image.jpg'', N''Céramique et zircon pour durabilité.'', NULL, NULL, 3, N''Matériaux Utilisés'', NULL),
    (39, N''/img/no-image.jpg'', N''Procédure en clinique.'', NULL, NULL, 3, N''Installation'', NULL)');
    IF EXISTS (SELECT * FROM [sys].[identity_columns] WHERE [name] IN (N'Id', N'AnchorImgUrl', N'Content', N'EventId', N'NewsId', N'ServiceId', N'Title', N'TrendId') AND [object_id] = OBJECT_ID(N'[DetailsParagraphs]'))
        SET IDENTITY_INSERT [DetailsParagraphs] OFF;
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE INDEX [IX_Appointments_DoctorId] ON [Appointments] ([DoctorId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE INDEX [IX_Appointments_ServiceId] ON [Appointments] ([ServiceId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE UNIQUE INDEX [IX_ContactsContents_GeneralInfosId] ON [ContactsContents] ([GeneralInfosId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE INDEX [IX_DetailsParagraphs_EventId] ON [DetailsParagraphs] ([EventId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE INDEX [IX_DetailsParagraphs_NewsId] ON [DetailsParagraphs] ([NewsId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE INDEX [IX_DetailsParagraphs_ServiceId] ON [DetailsParagraphs] ([ServiceId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE INDEX [IX_DetailsParagraphs_TrendId] ON [DetailsParagraphs] ([TrendId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    CREATE INDEX [IX_Faq_AboutContentId] ON [Faq] ([AboutContentId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20251106192226_SqlServerMigration'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20251106192226_SqlServerMigration', N'9.0.10');
END;

COMMIT;
GO

