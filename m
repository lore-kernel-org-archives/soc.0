Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944625;
	b=gODwUBGnqxJTOSxwzpg7/iHtk97F/IRnamxQRRerjWhsUVfQoAuVdeNX3ZeiMF5shPb9
	 Vy07DNtyC+5ibm4El6qh+2p80ReD4RHIjcg/sCjmR1EYdBCocTPfHv2FQTCbuidIKwGr/
	 bKaFNsEzZyGfjXOUnLYi6QyoPxWnss3atR9lO9HV0yr1m+3RIZNBIaKgCox3aUOOz09i/
	 S6bXdgPQAnMZyd9crs6nFRRQtq8fgH4TBIDv+8fjRfetfDDvwx8oOdL2+y71195dfslQK
	 +w43Pp15/XiIBIl72jyXhpW5rLgV3cepz2FFdYR/zH/POzdSDhHLTuwv6QPrCMSvDLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944625;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=x/ozkckvKik202Z27mnRQ0QaK8YJ8ILZQsX0+j9A75o=;
	b=mW6XtUhU50B926CgbdCyoKDC5oz8l7UbPKD4AnFKmRzq2cQRGD6oU+QTGhd75hIYXU0F
	 qIRS0FYKca4qvXCK4FnXsJ70BAI7Y0x6D3h1XZwrva2JHuhoq9yluItFlJcZUILcr2OoF
	 oMcAN21vgm5jfRu1rwA83/08GphKMLCWpcxe7kJioab/05XiZ9TJGaQzHWtO3ZD+/sX+G
	 F1s4LBNaandpOO1LVXmYDRWHqnqUfVwQbv8iyla50sU6wor1BFZAJbljfw1JOUssdWwMC
	 D2WhGIxSBJBFFgIGFQ29aYsf6dTdFhk1XD0B2UwY75EUr9vLu6HwCLkocOotHqAHlSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W545RCc0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4444D606A31A
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 23:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W545RCc0
Received: by smtp.kernel.org (Postfix)
	id 3648D1F00936; Thu, 10 Dec 2026 23:17:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C3161F0092B;
	Thu, 10 Dec 2026 23:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944625;
	bh=x/ozkckvKik202Z27mnRQ0QaK8YJ8ILZQsX0+j9A75o=;
	h=Date:From:To:Cc:Subject;
	b=W545RCc0fHrCVFS/BvbQmG2cZ0+KX6HnbEEN8obokQFIu4YB0xTVfAQlQihxuq1Za
	 ydF9w83ykM2kNt6FgYDSpwhu6GnUiM6zg6AWEn+ekarDXnPl1s2fZ7wlrlIx4Ch87p
	 cDz7urd7n8insIygDkwUpAujK6xSJcI10/W2WWktnrNxUgLkoG6BAwA0bk4qOL2wxF
	 UttSxs7OY8Z7j9fZ4rIAT0gjUFTzLOBbGSNYBsBEjZNnCUOlqiKgqfghUOoHdtvHEZ
	 ELHQ0/Miygg5HbV0anDNKg0CWI7ZbuhTso4K5o7Q6hB7fzmw8YW99PQYOmGnWBXMtV
	 NVw+1nFoMosQg==
Date: Thu, 10 Dec 2026 23:17:02 +0000
From: Conor Dooley <conor@kernel.org>
To: soc@kernel.org
Cc: conor@kernel.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 3/4] RISC-V config for v7.5
Message-ID: <20261210-tusk-lifter-a0e659c563bf@spud>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="WYf74E39/qoMorh4"
Content-Disposition: inline

--WYf74E39/qoMorh4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hey folks,

Another trivial one...

Cheers,
Conor.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git/ riscv-config-for-v7.5

for you to fetch changes up to 58baba6fc2ec6235f79c1e6ef4c1ce1a8173f51a:

  riscv: defconfig: enable OpenHW Group CVA6 APU support (2026-11-27 18:34:34 +0000)

----------------------------------------------------------------
RISC-V config for v7.5

Enable the to-be-added OpenHW Group platform in the riscv defconfig.

Signed-off-by: Conor Dooley <conor.dooley@microchip.com>

----------------------------------------------------------------
Marouene Boubakri (1):
      riscv: defconfig: enable OpenHW Group CVA6 APU support

 arch/riscv/configs/defconfig | 3 +++
 1 file changed, 3 insertions(+)

--WYf74E39/qoMorh4
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxsy7gAKCRB4tDGHoIJi
0k8jAPwI5YMXRrOkHLcB/YaYP6WbqzLieTTNOx4xmQ4It8ATtgEAkWwACbYZkVJX
UZpJ14efD6e9P5upGBwyAubd0ADKkwc=
=V+9n
-----END PGP SIGNATURE-----

--WYf74E39/qoMorh4--
