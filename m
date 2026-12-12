Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058327;
	b=w/JCgcHCbb0vKDmFpjn54hHEH0rkMZVmvNQBU+6NyFZPjPLge+iq4yO3iYRP7/8NprJ0
	 DyD6D7KkVPR/CJq6h/CrItIfxriOU9OVN31CrRxhdXe0A2hSI4mldVD7qOz5DOCC9hnrp
	 KDlUEOxkinF8lqm7FkP6k18LJ8+0783OAlMSAYy25+5U8XSr8oi0B3Uls60oVGiJlRykC
	 KU+bAPowPgotWez4FOVC3XKQENG0K3C+Dco1JTNvHzPnekE+bp3RQuVhuqiiwXk+OgVDf
	 cWhA3evfnIAsuo4f90VJ9KuQfiHoGHnT1k4iW11SSnprPeBScv/w8iq52C+FjNwcx+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058327;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=TsGRCRQvKUVSPH9oYMPeJOZUKz4TzQ0tm0YGa7v2keo=;
	b=vBAk4/JB0ZughTGwaLbzm1znxTyeYd03hbIM5+HpFN86jZsIeud+JUtv8h2J+IdhiDnf
	 5gJrVh9YX9CBj2eWWJHRCIIa2RtH4EUFOtuyNCHraq+hi2QBPV8ocb7rZjkkUxiW73MSj
	 JiAApC+qe540IIaOFUJYwmYMidkw5ya7SGgPrh7vJeJi9c9/W8kkNwBXweEGz5NfnQc6u
	 QQITbQ4mv/WugIVXBvOx1Tg9LSre+qyIy1teXtZ7hoQYPOg5qInKbFMT5gu63AjqrMsS/
	 evg7o0JdcUj7dYv+HcxB1OUKT5b2G8grwwpR+FCLlIvQ3WO/H4FXYsu2hrzSX6ar2FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=a4KoZCHD;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DFF606A31A
	for <soc@lists.linux.dev>; Sat, 12 Dec 2026 06:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64DFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=a4KoZCHD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797058324;
	bh=TsGRCRQvKUVSPH9oYMPeJOZUKz4TzQ0tm0YGa7v2keo=;
	h=Subject:From:To:Cc:Date;
	b=a4KoZCHDDekjUMqkTIrqlVBRqUJIi1vcNgGAPoghosDMWY4AZ/fd4idIJveG4EooV
	 Aunp4elIMS0LTgVA/mixAyWvrGQ82zFvEdcN7qZIRzu2WiVHc7bplH9+sTuWAsPOo3
	 i8y83xaDIuvmTHzE2wu2qGxobrJmaHzhAcfelkEr3I1x9Lc3xHEMET3na2faEUdTlt
	 3UHDFbo0aOPwXCeA/SaEBXJFBqyCBrPXPspid1hC/6PAS+LypIqLijzHFYKH1/YOWv
	 KqPp98dz6u3lxO9GTVsb1rq1+X1YFKlAcrRtJgNwAmvksAsGBmEtyveD7rA4MvhIGs
	 /qGrwpwPR56zw==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id CD1B860866;
	Sat, 12 Dec 2026 14:52:03 +0800 (AWST)
Message-ID: <08cf881529c9edc4797efac85cc5f627b7894ef1.camel@codeconstruct.com.au>
Subject: [GIT PULL] aspeed: First batch of driver changes for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc <soc@lists.linux.dev>
Cc: linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 17:22:03 +1030
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hello SoC maintainers,

A small one this time for the ASPEED SoC drivers.

Please pull.

Andrew

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/aspeed=
-7.5-drivers-0

for you to fetch changes up to d44af30861244de025488fc7f56f54b6006caffd:

  soc: aspeed: lpc-snoop: Switch to __nonnull_args() macro (2026-12-08 17:2=
1:12 +1030)

----------------------------------------------------------------
aspeed: First batch of driver changes for v7.5

Just the one tidy-up, adopting the __nonnull_args() macro in the
lpc-snoop driver.

----------------------------------------------------------------
Dmitry Ilvokhin (1):
      soc: aspeed: lpc-snoop: Switch to __nonnull_args() macro

 drivers/soc/aspeed/aspeed-lpc-snoop.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
