Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944168;
	b=ChJp4fJiSLUAzEI7eSnfGDf/mkiX7I4TeoU3NCJEyFa2B4t5VG4LNPd7TAoxQDAeYpCX
	 cVJwLpuPL3G3CAF4tO35sT9hCQbuo1OEsgEBJJEVP1tTL8cYArJlEcDxA83v6u1qT2F1a
	 54rNoJwIRB6IR6ORx68KAM6qG5q58zkYDBuLljDrgMqULTt1xsURTxOEj9kFuGh1GU57A
	 yI9QRKrQj1GsMogDA8aCWsRi49o5e/jFlJCEx3YuA5Z5mGoRWameSj3Dh2C+WB+sNl40w
	 jTr6TTq8LzCK0xuAg2mmbQb+tnndAwYXEbY9mpETa1GL7wuxgZ9SY/cadngaTJPY7Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944168;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=6ZNDlzOo5ONFIz/l1Wfu30CkqkqyY031AgEUctMJpRo=;
	b=UWHNMGnaGEbk8blp3xHvDbxnqF51SMGxpIczixdJiUMefKHgNs5uA/n4GzUS45LIGele
	 QNNeYvJpfdyt+czrwPWNj9F01Rg082/hCvu8estkE6aqIFoyujjWhZgy2ESTAuiQ9ovWM
	 KUILAXzZJQqwUSs8Xu+aKSRW421Zkuv2WSmpnp9J7bDBxKcvTIarPKB+Ko9xDHWEDPIVJ
	 Q+rPltq978ABtH5brPcm7GoL3q63KzsOi4Fr7FYR1pHvaQ5oNT3revFcfXvn5VjtZ0ykW
	 U9FYW9CbewvWA/RoIsrBkgRSMKBYNQiR0WTGhmioDRwxnI8kjHGK3xuhANRYT9jqbfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+btPi9U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D8D606A31A
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 23:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+btPi9U
Received: by smtp.kernel.org (Postfix)
	id C73D81F0092B; Thu, 10 Dec 2026 23:09:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91ADC1F00A04;
	Thu, 10 Dec 2026 23:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944168;
	bh=6ZNDlzOo5ONFIz/l1Wfu30CkqkqyY031AgEUctMJpRo=;
	h=Date:From:To:Cc:Subject;
	b=c+btPi9UM8WJ1E1kZw1pcsLXmKiSu7o+/JnrLf4DEPkBNQR3LxEieoE1JImpSX21T
	 q85qgx72oUJ0go0XESMjiu729dscpmUbopZddYBn5BCD4vlzZuvo14KiPD4NvI8pwg
	 h1inZjm0Xcy2wEMCSqywiHZily96hFkJ0V2nrzIgt+jCt/EUlsUGGlMpboVhu+3eZP
	 PDX2f3i1TfxMo2Qwczq4efh2Td7Eu/dHIRIOhhXmZs6V8Tcfi2rqhqgsncqhDUIJMq
	 9YJiOQMtLJXY6LOpKTu1Id9mVJLAKb2T244qX7KPXbt6IxLVt5p5GcTkhN98Xjuyat
	 WNSQfZrZJ5OCg==
Date: Thu, 10 Dec 2026 23:09:25 +0000
From: Conor Dooley <conor@kernel.org>
To: soc@kernel.org
Cc: conor@kernel.org, jic23@kernel.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 1/5?] RISC-V soc fixes for v7.5
Message-ID: <20261210-skillful-opt-ab6b1eb1680b@spud>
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
	protocol="application/pgp-signature"; boundary="NKk1K59A1tZce7Px"
Content-Disposition: inline

--NKk1K59A1tZce7Px
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hey folks,

This is basically a fixes PR that never got sent because I never got a fix
that I deemed required sending the PR post-haste, and can be merged as a
normal part of the merge window.

Cheers,
Conor.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git/ riscv-soc-fixes-for-v7.5

for you to fetch changes up to 6fdd47bf37367d2b5fa4318a8ab5b7477e71c8f0:

  soc: microchip: mpfs-sys-controller: put the flash device reference (2026-11-05 18:38:35 +0000)

----------------------------------------------------------------
RISC-V soc fixes for v7.5

Couple of fixes for drivers that probably came people using LLMs or
other tools, hence I judged to be low priority. Two for SiFive's ccache,
one for the system controller bits on Microchip's PolarFire SoC.

Signed-off-by: Conor Dooley <conor.dooley@microchip.com>

----------------------------------------------------------------
Avi Weiss (1):
      cache: sifive_ccache: propagate IRQ count errors

Wentao Liang (1):
      soc: microchip: mpfs-sys-controller: put the flash device reference

zhang jiao (1):
      cache: sifive: Add bounds check for interrupt count in probe

 drivers/cache/sifive_ccache.c               | 10 ++++++++--
 drivers/soc/microchip/mpfs-sys-controller.c |  4 ++++
 2 files changed, 12 insertions(+), 2 deletions(-)

--NKk1K59A1tZce7Px
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxsxJQAKCRB4tDGHoIJi
0mqKAQCGpWfGNzsESFVJ8wKQ4LR1Jc8DwqEqY2vvQ9EaJwCSvgD9GhHdf/eXi27u
MmYqz74phiQamSndZJx9oKYrEqcQiQc=
=FyBp
-----END PGP SIGNATURE-----

--NKk1K59A1tZce7Px--
