DROP DATABASE IF EXISTS etec;

CREATE DATABASE etec;
USE etec;

CREATE TABLE alunos(
cd_aluno INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
nm_aluno VARCHAR(80) NOT NULL,
ds_matricula VARCHAR(20) NOT NULL,
ds_email VARCHAR(80) NOT NULL
);

CREATE TABLE professores(
cd_professor INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
nm_professor VARCHAR(80) NOT NULL,
ds_email VARCHAR(80) NOT NULL
);

CREATE TABLE disciplinas(
cd_disciplina INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
nm_disciplina VARCHAR(80) NOT NULL,
ds_carga_horaria INT NOT NULL
);

CREATE TABLE professor_disciplina(
cd_prof_disc INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
cd_professor INT NOT NULL,
cd_disciplina INT NOT NULL,
FOREIGN KEY (cd_professor) REFERENCES professores(cd_professor),
FOREIGN KEY (cd_disciplina) REFERENCES disciplinas(cd_disciplina)
);

INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Brenno', '25099', 'BRENNO@GMAIL.COM');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Dandara', '25072', 'dandaranavarro2@gmail.com');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Nicollas', '25130', 'nicollas.mello01@aluno.cps.sp.gov.br');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Matheus', '25048', 'matheus.lima45@aluno.cps.sp.gov.br');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Luan', '26213', 'luan.costa4@aluno.cps.sp.gov.br');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Lucas Cintra dos Reis', '25283', 'lcintra2010@gmail.com');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Pedro Henrique França Ribeiro', '25200', 'pedro.ribeiro34@aluno.cps.sp.gov.br');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Talita Macedo de Oliveira', '25079', 'talita.oliveira9157@gmail.com');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Gustavo', '25027', 'gustavinhoale15@gmail.com');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Davi Santos Inácio Araújo', '25139', 'davi.araujo12@aluno.cps.sp.gov.br');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Bruna', '25100', 'bpaschotto@gmail.com');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Higa', '25137', 'matheusrossihigaaa@gmail.com');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Karoliny', '26233', 'karoliny.menezess@gmail.com');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('LK', '25093', 'lucas.costa41@aluno.cps.sp.gov.br');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Guilherme Café', '25062', 'guizitolevi@gmail.com');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Levi', '25094', 'levi.antoniassi@gmail.com');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Giovanna', '25208', 'borgesdesouzasantosgi@gmail.com');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Matheus Vittoretti Amoroso da Costa', '25185', 'matheus.costa35@aluno.cps.sp.gov.br');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Thiago Camilo', '25064', 'thiagodscamilo@gmail.com');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Kaio', '25056', 'kaionovais27@gmail.com');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Matheus Rocha Silva', '25090', 'matheus.rocha.silva.2010@gmail.com');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Marco', '25105', 'marco.pinho@aluno.cps.sp.gov.br');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('João Victor Rodrigues', '25182', 'joegao121@gmail.com');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Luccas Santos Barbosa', '25191', 'Luccas.barbosa@aluno.cps.sp.gov.br');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Ricard', '25163', 'ricardhenriqu@gmail.com');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Lucas de Lorena Lima', '25199', 'lucaslorenalima892@gmail.com');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Bruno', '25212', 'Bruno.conceicao01@aluno.cps.sp.gov.br');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Murilo', '26230', 'murilodeoliveirachaga@gmail.com');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Arthur', '25213', 'arthur.paixao01@aluno.cps.sp.gov.br');
INSERT INTO alunos (nm_aluno, ds_matricula, ds_email) VALUES ('Guilherme Mendes', '25172', 'guilherme.oliveira142@aluno.cps.sp.gov.br');

INSERT INTO professores (nm_professor, ds_email) VALUES ('Matheus Calixto de Oliveira', 'matheus.oliveira@cps.sp.gov.br');
INSERT INTO professores (nm_professor, ds_email) VALUES ('Oswaldo Luiz Paquier Bertoli', 'oswaldo.bertoli@cps.sp.gov.br');
INSERT INTO professores (nm_professor, ds_email) VALUES ('Augusto Fabiano Abranches', 'augusto.abranches@cps.sp.gov.br');
INSERT INTO professores (nm_professor, ds_email) VALUES ('Amauri Rodrigues', 'amauri.rodrigues@cps.sp.gov.br');
INSERT INTO professores (nm_professor, ds_email) VALUES ('Celso Aparecido', 'celso.aparecido@cps.sp.gov.br');
INSERT INTO professores (nm_professor, ds_email) VALUES ('Dimorie Silva', 'dimorie.silva@cps.sp.gov.br');
INSERT INTO professores (nm_professor, ds_email) VALUES ('Ivan dos Santos', 'ivan.santos@cps.sp.gov.br');
INSERT INTO professores (nm_professor, ds_email) VALUES ('José Adriano', 'jose.adriano@cps.sp.gov.br');
INSERT INTO professores (nm_professor, ds_email) VALUES ('Júlio César', 'julio.cesar@cps.sp.gov.br');
INSERT INTO professores (nm_professor, ds_email) VALUES ('Meire Mamede', 'meire.mamede@cps.sp.gov.br');
INSERT INTO professores (nm_professor, ds_email) VALUES ('Patrícia Augusto', 'patricia.augusto@cps.sp.gov.br');
INSERT INTO professores (nm_professor, ds_email) VALUES ('Rodrigo Ferraz', 'rodrigo.ferraz@cps.sp.gov.br');
INSERT INTO professores (nm_professor, ds_email) VALUES ('Willians Souza', 'willians.souza@cps.sp.gov.br');

INSERT INTO disciplinas (nm_disciplina, ds_carga_horaria) VALUES ('Programação Web', 80);
INSERT INTO disciplinas (nm_disciplina, ds_carga_horaria) VALUES ('Banco de Dados', 60);
INSERT INTO disciplinas (nm_disciplina, ds_carga_horaria) VALUES ('Programação Moble', 80);
INSERT INTO disciplinas (nm_disciplina, ds_carga_horaria) VALUES ('Desenvolvimento de Sistemas', 100);
INSERT INTO disciplinas (nm_disciplina, ds_carga_horaria) VALUES ('Fisíca', 80);
INSERT INTO disciplinas (nm_disciplina, ds_carga_horaria) VALUES ('Português', 60);
INSERT INTO disciplinas (nm_disciplina, ds_carga_horaria) VALUES ('história', 60);
INSERT INTO disciplinas (nm_disciplina, ds_carga_horaria) VALUES ('Inglês', 40);
INSERT INTO disciplinas (nm_disciplina, ds_carga_horaria) VALUES ('Quimica', 60);
INSERT INTO disciplinas (nm_disciplina, ds_carga_horaria) VALUES ('Matemática', 40);
INSERT INTO disciplinas (nm_disciplina, ds_carga_horaria) VALUES ('Geografia', 60);
INSERT INTO disciplinas (nm_disciplina, ds_carga_horaria) VALUES ('Biólogia', 40);
INSERT INTO disciplinas (nm_disciplina, ds_carga_horaria) VALUES ('Educação Fisica', 40);
INSERT INTO disciplinas (nm_disciplina, ds_carga_horaria) VALUES ('Ética', 40);

INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (1, 1);
INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (1, 2);
INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (1, 3);
INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (1, 4);
INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (2, 2);
INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (2, 1);
INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (2, 4);
INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (3, 3);
INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (4, 10);
INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (5, 5);
INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (6, 14);
INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (7, 7);
INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (8, 9);
INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (9, 12);
INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (10, 6);
INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (11, 8);
INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (12, 11);
INSERT INTO professor_disciplina (cd_professor, cd_disciplina) VALUES (13, 13);