# The update that was changed

sections: 3.3
objectives: 1.4 Hashing; 1.4 Digital signatures
new exam: 1.3, 2.5

## Complaint

Three websites offer the same update: north, south and west. One download was damaged on the way. Another was changed on purpose, by somebody who hoped you wouldn't notice. The vendor's public key is in `vendor.pub`.

## Your job

1. Go to the client, in this window. The line will then start with `client:~#`: `./lab.sh shell client`
2. Look at what each site offers: the update, its checksum in `SHA256SUMS`, and the vendor's signature of that checksum in `SHA256SUMS.sig`: `ls updates/*`
3. Go into the folder of each site. Does the update match its checksum? `sha256sum` can check that.
4. In each folder, also find out if the checksum really comes from the vendor. The signature and the vendor's public key tell you. The tool is `openssl dgst`.
5. Which site was changed on purpose? Type `exit`, so you are back on your own computer. Then give your answer, with north, south or west in place of SITE: `./lab.sh check SITE`

## Hints

1. Task 3: Use north, south or west in place of SITE: `cd ~/updates/SITE && sha256sum -c SHA256SUMS`
2. Task 4: Do this in the folder of each site. `Verified OK` means that it is the vendor's: `openssl dgst -sha256 -verify ~/vendor.pub -signature SHA256SUMS.sig SHA256SUMS`
3. Task 5: At one site, the update doesn't match its checksum. Is that damage, or somebody who hoped you wouldn't notice?
4. Task 5: Whoever changes a file on purpose also writes a new checksum. But nobody can make the vendor's signature without the vendor's private key.

## Afterwards

A hash proves that a file matches its checksum. It doesn't prove who wrote the checksum. The attacker changed the file **and** the checksum, so the hash was fine. The signature wasn't, because that takes the vendor's private key.

**In a real job:** a checksum on the same page as the download only catches accidents. Look for a signature, and get the public key from somewhere else.

**On the exam:** hashing gives **integrity**. A digital signature gives integrity, **authentication** and **non-repudiation**: the signer can't say later "that wasn't me".
