-- CreateTable
CREATE TABLE "public"."Utilisateur" (
    "id" SERIAL NOT NULL,
    "nom" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "mot_de_passe" TEXT NOT NULL,
    "avatar" TEXT,
    "role" TEXT NOT NULL,
    "deleted" BOOLEAN NOT NULL DEFAULT false,

    CONSTRAINT "Utilisateur_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Admin" (
    "id" SERIAL NOT NULL,
    "utilisateur_id" INTEGER NOT NULL,

    CONSTRAINT "Admin_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Agent" (
    "id" SERIAL NOT NULL,
    "utilisateur_id" INTEGER NOT NULL,

    CONSTRAINT "Agent_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Etudiant" (
    "id" SERIAL NOT NULL,
    "utilisateur_id" INTEGER NOT NULL,
    "sexe" TEXT NOT NULL,
    "matricule" TEXT NOT NULL,
    "filiere" TEXT NOT NULL,
    "niveau" TEXT NOT NULL,

    CONSTRAINT "Etudiant_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Bloc" (
    "id" SERIAL NOT NULL,
    "nom_bloc" TEXT NOT NULL,
    "description" TEXT,

    CONSTRAINT "Bloc_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Etage" (
    "id" SERIAL NOT NULL,
    "numero_etage" TEXT NOT NULL,
    "id_bloc" INTEGER NOT NULL,

    CONSTRAINT "Etage_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Chambre" (
    "id" SERIAL NOT NULL,
    "code" TEXT NOT NULL,
    "numero" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "capacite" INTEGER NOT NULL,
    "etat" TEXT NOT NULL,
    "id_etage" INTEGER NOT NULL,

    CONSTRAINT "Chambre_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Affectation" (
    "id" SERIAL NOT NULL,
    "etudiant_id" INTEGER NOT NULL,
    "chambre_id" INTEGER NOT NULL,
    "date_debut" TIMESTAMP(3) NOT NULL,
    "date_fin" TIMESTAMP(3) NOT NULL,
    "effectuee_par" INTEGER NOT NULL,
    "type_affectation" TEXT NOT NULL,

    CONSTRAINT "Affectation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."ModeleCodification" (
    "id" SERIAL NOT NULL,
    "nom_modele" TEXT NOT NULL,
    "deleted" BOOLEAN NOT NULL DEFAULT false,

    CONSTRAINT "ModeleCodification_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Historique" (
    "id" SERIAL NOT NULL,
    "action" TEXT NOT NULL,
    "utilisateur_id" INTEGER NOT NULL,
    "etudiant_id" INTEGER NOT NULL,
    "chambre_id" INTEGER NOT NULL,
    "date" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Historique_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Utilisateur_email_key" ON "public"."Utilisateur"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Admin_utilisateur_id_key" ON "public"."Admin"("utilisateur_id");

-- CreateIndex
CREATE UNIQUE INDEX "Agent_utilisateur_id_key" ON "public"."Agent"("utilisateur_id");

-- CreateIndex
CREATE UNIQUE INDEX "Etudiant_utilisateur_id_key" ON "public"."Etudiant"("utilisateur_id");

-- CreateIndex
CREATE UNIQUE INDEX "Etudiant_matricule_key" ON "public"."Etudiant"("matricule");

-- CreateIndex
CREATE UNIQUE INDEX "Chambre_code_key" ON "public"."Chambre"("code");

-- AddForeignKey
ALTER TABLE "public"."Admin" ADD CONSTRAINT "Admin_utilisateur_id_fkey" FOREIGN KEY ("utilisateur_id") REFERENCES "public"."Utilisateur"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Agent" ADD CONSTRAINT "Agent_utilisateur_id_fkey" FOREIGN KEY ("utilisateur_id") REFERENCES "public"."Utilisateur"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Etudiant" ADD CONSTRAINT "Etudiant_utilisateur_id_fkey" FOREIGN KEY ("utilisateur_id") REFERENCES "public"."Utilisateur"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Etage" ADD CONSTRAINT "Etage_id_bloc_fkey" FOREIGN KEY ("id_bloc") REFERENCES "public"."Bloc"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Chambre" ADD CONSTRAINT "Chambre_id_etage_fkey" FOREIGN KEY ("id_etage") REFERENCES "public"."Etage"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Affectation" ADD CONSTRAINT "Affectation_etudiant_id_fkey" FOREIGN KEY ("etudiant_id") REFERENCES "public"."Etudiant"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Affectation" ADD CONSTRAINT "Affectation_chambre_id_fkey" FOREIGN KEY ("chambre_id") REFERENCES "public"."Chambre"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Affectation" ADD CONSTRAINT "Affectation_effectuee_par_fkey" FOREIGN KEY ("effectuee_par") REFERENCES "public"."Utilisateur"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Historique" ADD CONSTRAINT "Historique_utilisateur_id_fkey" FOREIGN KEY ("utilisateur_id") REFERENCES "public"."Utilisateur"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Historique" ADD CONSTRAINT "Historique_etudiant_id_fkey" FOREIGN KEY ("etudiant_id") REFERENCES "public"."Etudiant"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Historique" ADD CONSTRAINT "Historique_chambre_id_fkey" FOREIGN KEY ("chambre_id") REFERENCES "public"."Chambre"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
