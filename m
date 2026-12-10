Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944490;
	b=QWC7jL3+b76iXGPwuH8WGawQVl9IXooZqtZCmL6+aFgBaX+T6+3+CIc8Vo4fJ4wSayH3
	 F6LfQ+Ktt71iUYERfX1RU5IG/siLtD9vZ1NGqeoOZFGI/fKmzLIx8fDdiUXBeBsS1Rf9U
	 J44QkvkylAXMBKXcYGD69LnMn5zPIACxWHNb7q8IljInDyUylfcRzMejLs1Cv2TK81/MO
	 jTNDmlJxowqVOCnYiWFP+vYIlMVymWs2w1zhmxV2B9t6rMWpeA1ObqEEuE3/FykbHRwxE
	 Rw1B4MdjyHAJQBnrqYLN9CvravtIFUp+A7uOUscCrKXkv/ipw0z2INNqVT2sh+bTtCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944490;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=fPQZj+6fT7CbBs3zIziFqIS+HNqxj9ozf946fGfNuAs=;
	b=OwlBtL28OnBkAAE09PC29ScsSbbwuPv1zrUIjvTTYAO8LSLvKwmFopvaDoU/22+d4y3A
	 XF+KUVubusE1l40mp7D7aMEYgr7X3E/gXklE4x+xK0ka+5AsGFKNQcWCI1BpNnYY+RHi8
	 JQZCH06HbDwgLtylzXF/W6IqdNFtxfD7LHEM4h71Z9/Tj3qbWIZlcrokp+OJd0kr0oLGF
	 LCWtbLP/qhGxVNA1v2sGwj5uCFVGT1aURh0JxnPTb2MEgRHEv89q8v8OGl0V1iP4IdqTC
	 lRiT34tEFtcH4vcVW7MqXboLB4FmAnCkggV0qGPfjTu0xqy95nUFaiC2cLN0+Lf674A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAIGSvPj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57546606A31D
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 23:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAIGSvPj
Received: by smtp.kernel.org (Postfix)
	id 0B4E31F0092B; Thu, 10 Dec 2026 23:14:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB7931F00936;
	Thu, 10 Dec 2026 23:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944489;
	bh=fPQZj+6fT7CbBs3zIziFqIS+HNqxj9ozf946fGfNuAs=;
	h=Date:From:To:Cc:Subject;
	b=QAIGSvPjphyeErRQrn7BFnP+rYY9v4xnysksVielQpukY/lQOVCDo7w+8bGTuF+K/
	 sBdVLfT8IXYs39dleCZ9us5UjJ0i1BjqZ9Q7u34c3wJPhd/Vr6+lF6iHhRX/DzolOY
	 nVWN0RFfsEjzLapbPQrXV4Tc50tODsnjGybAOjuasehM0BAb0IBcwv+mzk1O0vjjSq
	 /RutU5fWhIjIUVoewqzAIerIBs8M2YKM0A9A/InfJ0P4vXaDrn3V9Abu6xwywwZsoN
	 08c47g1cF5sxYOQT6Meal41GhFK6XLwfeJViY0NLE3HfeVTcj4wvqZpa5T14fzzNLo
	 9Q6X0pXrJZ9+A==
Date: Thu, 10 Dec 2026 23:14:46 +0000
From: Conor Dooley <conor@kernel.org>
To: soc@kernel.org
Cc: conor@kernel.org, jic23@kernel.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 2/5?] standalone cache drivers for v7.5
Message-ID: <20261210-copy-dizzy-4b95b571e308@spud>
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
	protocol="application/pgp-signature"; boundary="m42tVaf30HFejGnM"
Content-Disposition: inline

--m42tVaf30HFejGnM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hey folks,

I feel like I am constantly repeating myself every release, because I
seem to expect stuff to land that does not land and my PRs are tiny.
This time around, it's a "big" patchset for the ax45mp cache that I
thought would be ready but isn't, leaving us with just one patch..

Conor.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git/ cache-for-v7.5

for you to fetch changes up to 4d61dc7a31fababc1cc19d147a6f0951ef5980be:

  cache: sifive_ccache: Enable all ways on EIC7700 (2026-11-05 18:44:26 +0000)

----------------------------------------------------------------
standalone cache drivers for v7.5

A solitary patch to enable all cache ways on the Eswin EIC7700,
because firmware does not do it.

Signed-off-by: Conor Dooley <conor.dooley@microchip.com>

----------------------------------------------------------------
Pinkesh Vaghela (1):
      cache: sifive_ccache: Enable all ways on EIC7700

 drivers/cache/sifive_ccache.c | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

--m42tVaf30HFejGnM
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxsyZgAKCRB4tDGHoIJi
0o1qAQC+aZMlFBDIzVqvr1/ULjKHL1rgLE3B/sUIEmHur7+mKwD/Qa5aGQ8KDZwV
n91qedE+b+R+vXCWU8waQbwB1dkfAg0=
=B7Ta
-----END PGP SIGNATURE-----

--m42tVaf30HFejGnM--
