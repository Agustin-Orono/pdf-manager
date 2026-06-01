CREATE DATABASE mis_PDF_Manager_DB
use mis_PDF_Manager_DB

-- ========================
-- Usuarios
-- ========================
CREATE TABLE [dbo].[Users](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[username] [varchar](100) NOT NULL,
	[email] [varchar](100) NOT NULL,
	[password] [varchar](100) NOT NULL,
	[description] [varchar](200) NULL,
	[profile_img_path] [nvarchar](200) NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]
GO

INSERT [dbo].[Users] ([id], [username], [email], [password], [description], [profile_img_path]) VALUES (1, N'alex', N'alex_pumari@gmail.com', N'123', N'Descripción por defecto', N'users/1/profile.png')
INSERT [dbo].[Users] ([id], [username], [email], [password], [description], [profile_img_path]) VALUES (2, N'agustin', N'agustin_oroño@gmail.com', N'123', N'Descripción por defecto', NULL)
INSERT [dbo].[Users] ([id], [username], [email], [password], [description], [profile_img_path]) VALUES (1002, N'Xx_MapitosCapito09_xX', N'putosimelees@gmail.com', N'pepe', N'Descripción por defecto', NULL)
INSERT [dbo].[Users] ([id], [username], [email], [password], [description], [profile_img_path]) VALUES (1003, N'gonzalo', N'reynozo27@gmail.com', N'123', N'Descripción por defecto', NULL)
SET IDENTITY_INSERT [dbo].[Users] Off
SET ANSI_PADDING ON
GO

SELECT * FROM Users

-- ========================
-- Categorías / Géneros
-- ========================
CREATE TABLE Genres (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(100) NOT NULL
);

-- ========================
-- Autores
-- ========================
CREATE TABLE Authors (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(255) NOT NULL UNIQUE
);



-- ========================
-- Documentos
-- ========================
CREATE TABLE Documents (
    id INT PRIMARY KEY IDENTITY(1,1),
    title NVARCHAR(255) NOT NULL,           -- Nombre del documento
    description NVARCHAR(MAX),              -- Descripción general (opcional)
    published_year INT,						-- Año de publicación
    file_path NVARCHAR(500) NOT NULL,       -- Ruta del archivo en el servidor
    file_size INT,                          -- Tamaño en KB o bytes
    created_at DATETIME DEFAULT GETDATE(),  -- Fecha de subida

    user_id INT NOT NULL,                   -- FK al usuario que subió
    author_id INT NOT NULL,                 -- FK al autor

    FOREIGN KEY (user_id) REFERENCES Users(id),
    FOREIGN KEY (author_id) REFERENCES Authors(id)
);

CREATE TABLE DocumentGenres (
    document_id INT NOT NULL,
    genre_id INT NOT NULL,
    PRIMARY KEY (document_id, genre_id),
    FOREIGN KEY (document_id) REFERENCES Documents(id),
    FOREIGN KEY (genre_id) REFERENCES Genres(id)
);


use master

SELECT  
    d.id,
    d.title AS Title,
    d.description AS Description,
    d.published_year AS Año,
    a.name AS Author,
    g.name AS Genre
FROM Documents d
INNER JOIN Authors a ON d.author_id = a.id
INNER JOIN DocumentGenres dg ON d.id = dg.document_id
INNER JOIN Genres g ON dg.genre_id = g.id;

SELECT * FROM Authors
