Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540751;
	b=uq7NueU3Wk90nYfsuSNaSWY67KThC+ouyQUecQpTT/Y3WMNR4zwBuOmPP7/bEdD53/rE
	 1LvuW9YsT0jPycTNtYhKNBV6nyUq64A5OpH0XseNN884DybHmK3VaE9euztSgINMBMVdw
	 HjSFWHUTpbLb2+csPuQYsrJYh3syBArbKh8FX1Dy4Cvezir65HpK/RFV+uH9IOaw4I5RB
	 4MCqj3DqSKSt/jymViQhQRv1AU7u4XVzaBKBcdqVn7pwWFTMVlnYJxB3AMaS8HgujW3we
	 ZiInn3ZvE7elS36mJYWnKN1I/fF0ayQXOyS+JztLhKiVWKLwocWdSCe14skLkNnjanQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540751;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 Reply-To:From:To:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender;
	bh=J2V8cM0a2e4X7SnCrfkL5IEslgcoVXOoWyQKTSwWEb8=;
	b=HZlVdnfiDcQY9v66yraujZCGMV9Qde/W9+q7RXdbpyMw7Ka+69wN0GkbQ+8c53J58c6k
	 ZzLKLPT72SlhNqDUcwI3z/Tv3EQBgnEPV01wr+Zv2L7g++sAP2Wfbl+hX8gO1h3bZvo5l
	 RHkgYo3KunZiieEVcscJfRkjP9y5cKOjUO4Zl590uvJVPAtsVGHeAeAWvU/C5/CZTEBNU
	 4Zcibe8a41gctetropdKkQ5F2APwak0e34DJrQ7XMTTYfl7ZVdbtDmQzGwbQfZbMoBjuV
	 OIMu8XJh3iZl7h6L4IPX9P0nUnBAnSzXSP8dVo+z+ixNlce0rcXUbGy3/j7rADO/lcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=decora.kinex12.com header.i=@decora.kinex12.com header.a=rsa-sha256 header.s=default header.b="vJglx/wr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB9D606A31D
	for <soc@lists.linux.dev>; Thu, 17 Dec 2026 20:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=decora.kinex12.com header.i=@decora.kinex12.com header.a=rsa-sha256 header.s=default header.b=vJglx/wr
Received: by smtp.kernel.org (Postfix)
	id 77C5A1F000DA; Thu, 17 Dec 2026 20:52:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.182.203.53
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797540751;
	b=xthZJyMobypyvRMMkwycl9xdmADtgEN6ThkijJrgkM9NHaS/RCATAdahIWRv3DjerAXS
	 Jt3nAUuUQQM5Kv3dSc5MfxoQvHGIgGkowJE+brJb1EOGdHc3UlINkhcPzM5pUlqlsxg1V
	 VVvlscxgzdMuXcMarHH8CMZ49cEiNlNElZhvAidgIAwb6yJMx8XOpA1Iwl7EgEEmgS9dl
	 Uo1wXJxsTdAAd1rPRCz8S4FNlpzgFVNoO+gp3N2JsoAkMUfg9ncLUjNivEkZexFhfObDB
	 ZxxukzInC37mYtMAy3c6qclWVUSnPoUy2giU/nOY2F6eSTdq6BzLicgrWzXLbcZYbfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797540751;
	h=DMARC-Filter:DKIM-Signature:Received:Reply-To:From:To:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender;
	bh=J2V8cM0a2e4X7SnCrfkL5IEslgcoVXOoWyQKTSwWEb8=;
	b=PxEi9H1iHo7MU2qjCeyhjeXWL9tZXkHoYy8grOiXL/TOekpEYXzs8KdCaOuxj+EbO78Y
	 b6tXSVeAZ+ZFODI+Z9J7GzH21iLPHBkrVtw9K0QhHY4MFisXwj8H9FF5Tf8FGd70O+KHC
	 aP49WfRFonujRdJOz55p42cZHNXSVn8o3a5CMJNzs2YAVtp4UqcbZgl+aGjOrwrbGY8g6
	 bHSSrEim3QMTL1bOBMDy6ub0CpvAmmHyBxD18GbAWb57Fjhc/jh26jS6VHXtoRQS1RBXu
	 Cc119mwnf9HJxLywUirFvgwK6IoaTISB5fr/9+oFU+cNgf90LPvcCAkMn2swKaYUDeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=decora.kinex12.com header.i=@decora.kinex12.com header.a=rsa-sha256 header.s=default header.b="vJglx/wr";
	dmarc=none header.from=decora.kinex12.com;
	spf=none smtp.mailfrom=decora.kinex12.com;
	arc=none smtp.remote-ip=209.182.203.53
Received: from ded3700.inmotionhosting.com (ded3700.inmotionhosting.com [209.182.203.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD35B1F000D9
	for <soc@kernel.org>; Thu, 17 Dec 2026 20:52:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=decora.kinex12.com header.i=@decora.kinex12.com header.a=rsa-sha256 header.s=default header.b=vJglx/wr
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org AD35B1F000D9
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=decora.kinex12.com
Authentication-Results: smtp.kernel.org; spf=none smtp.mailfrom=decora.kinex12.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=decora.kinex12.com; s=default; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID:Date:To:From:Reply-To:Sender:Subject:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=J2V8cM0a2e4X7SnCrfkL5IEslgcoVXOoWyQKTSwWEb8=; b=vJglx/wrxbekwzNShuPd7vAhiL
	wQGI4W0ZUMIa/JPPFfIvPs/FV0jFo5c5z2fl7CSgI+z/h4tnQ7NXkC5L7BfbvrmC43P/2D7e55Ae9
	06r0UDGSSHEUNIZgt+AocjBuXya4FXeU4JLX4DY0Zm0Vziq9leBhnm6PJH70uxGIoyx9kVkA0RS39
	LAQK48Q1cB3hqG+Ugguum4fkAx4RijMiNKu8T8YNYSEmkn5Jrevj2fdDO4Xr0N/zicEnqj/bqTqDA
	UxOziv/XY8hBMXJIILHOAcSYO1IhaE34uTUbnsxa1F5ybqGrE9SoO+2XH5nyvpIf1gQMwe6eL8xkU
	ouUDgFHw==;
Received: from [45.137.126.83] (port=56882 helo=decora.kinex12.com)
	by ded3700.inmotionhosting.com with esmtpa (Exim 4.100.3)
	(envelope-from <hosting@decora.kinex12.com>)
	id 1xeISd-000000002aj-4ARw
	for soc@kernel.org;
	Thu, 17 Dec 2026 12:52:24 -0800
Reply-To: maria_elisabeth_schaeffler08@aol.com
From: "Maria-Elisabeth Schaeffler"<hosting@decora.kinex12.com>
To: soc@kernel.org
Date: 17 Dec 2026 20:52:22 +0000
Message-ID: <20261217205222.F81188A891677C34@decora.kinex12.com>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - ded3700.inmotionhosting.com
X-AntiAbuse: Original Domain - kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - decora.kinex12.com
X-Get-Message-Sender-Via: ded3700.inmotionhosting.com: authenticated_id: hosting@decora.kinex12.com
X-Authenticated-Sender: ded3700.inmotionhosting.com: hosting@decora.kinex12.com

Guten Tag,

ich bin Maria-Elisabeth Schaeffler, eine deutsche Unternehmerin,=20
Investorin und Gesch=C3=A4ftsf=C3=BChrerin der Schaeffler-Gruppe. Ich bin=
=20
eine der Eigent=C3=BCmerinnen der Schaeffler-Gruppe. Ich habe 35=20
Prozent meines Privatverm=C3=B6gens f=C3=BCr wohlt=C3=A4tige Zwecke gespend=
et.=20
Zudem habe ich zugesagt, weitere 35 Prozent im Jahr 2026 an=20
Privatpersonen zu spenden. Ich habe mich dazu entschlossen, Ihnen=20
2.400.000 =E2=82=AC zu spenden. Falls Sie an meiner Spende interessiert=20
sind, kontaktieren Sie mich bitte f=C3=BCr weitere Informationen.

Mehr =C3=BCber mich k=C3=B6nnen Sie zudem unter dem folgenden Link=20
erfahren:

https://en.wikipedia.org/wiki/Maria-Elisabeth_Schaeffler

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
Mit freundlichen Gr=C3=BC=C3=9Fen,
Maria-Elisabeth Schaeffler,
Gesch=C3=A4ftsf=C3=BChrerin der Schaeffler-Gruppe.
