Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797088943;
	b=d0ChoPym9Pgmu9Hx0U13aYRe1EpK6C4C6JGCxZg5OADvoYfi7NVHGmMz7wXq60JMCy+b
	 6G9sGMCTm6YwHg0SJT1LMDoOQ8XsrCHw6KBIDBzSBe4aMTacfi8zhyybKxS/QplCKN3/6
	 rpTvpOk5UnuZ2StT6O+ruJVKbpzuweM7YIAujJy/SXKIaP5JlZnCgw9ugZCHvdAlP73QE
	 Mrg4Pq+vOSlh/cegc5bpCPuqTybkVjomPPInlWTqCNCBRzGcmjMM/Zv90j+xOAPUMEWQY
	 KOjpUa2oSkU6ayK4eLX/gCvDWwhVTOIrHdZUSX6nEY/ixwruSvkJKRdoWJkkl6hR7Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088943;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 Reply-To:From:To:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender;
	bh=/GSw9P7djNcnndyM/6y7esHwCTsdjY67/VXKVj56FfU=;
	b=1s4idK044iv7wJSGC8UTOYXqlyGvrPqm7xbSvhXkFBTirvPhVinb1UCfNDLHy+vTRTr+
	 A6+cxlOUkj/IrWH3B6OURJ75oQtgEC29CBfBlvwhmUoeNpwXDnhJJjLUoSCL+0MmVNFjL
	 4b4LouKxiqohqs7kk3eqZhUpKRLIMUK1rY8FXtueXrT1vwnFbJ24yehICdONMmwDd9lWE
	 1MW0mM1d4m2y6WzQ++1gZl/7v+ALYhlhY7DNFlM20SVcRyjoaMMuwZERDnsJenXuIZGEy
	 N0YvYBVcAyhCLYe4qeb1gITk6i+jn9ewXI/If6+MhJ8H94JJdXVI82rHAyShOaJNULA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=decora.kinex12.com header.i=@decora.kinex12.com header.a=rsa-sha256 header.s=default header.b=GIHFFL6y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF6B606A31A
	for <soc@lists.linux.dev>; Sat, 12 Dec 2026 15:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=decora.kinex12.com header.i=@decora.kinex12.com header.a=rsa-sha256 header.s=default header.b=GIHFFL6y
Received: by smtp.kernel.org (Postfix)
	id 1C1C81F00936; Sat, 12 Dec 2026 15:22:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.182.203.53
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797088943;
	b=Tp96UR1Sw+lyJzfRn9Gz3ylqv3hn7oDHIq746eYs3vxfDvQgcN8iv6D/e9KPUyUhHCEm
	 rloibKPCWpxRUjzV8/Xrs8rc1pXv8cXmN/RNvBmlM+iat1V99G8qoR2PU3ZhQeR8v9fgb
	 VD/OEltfJcqz00SzIsl1q88usFmv3IbL4YaeMw1zeSHXDaJ2HnwZEHinlbigu/9bHfP6Y
	 JVuorRR852swFPdrOC2awER8BrhKgIbeSi97y7MnE3+yGoocAvZhkD6KqFGVl/SSncVlt
	 t/lDpNBhrJvGmU8reFr9IcDdUY15BDk1rWNBFRPcP7vCNo3Xn8THWnmAtglVrY7m67w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797088943;
	h=DMARC-Filter:DKIM-Signature:Received:Reply-To:From:To:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender;
	bh=/GSw9P7djNcnndyM/6y7esHwCTsdjY67/VXKVj56FfU=;
	b=o0dHJAPBd5Bk3SOO2dSLD9EwSBpNT4B4riFGR6w/kckTNM38sICo/3UGv03w2can3gnc
	 lfWfT8mMkSgaOQugcUUmoTNzejm576esYLCk4V2MHFQc9EpQZme2heHOq+a9+ruxgLuI/
	 k255cezALVQEHQWPmFNhn7GIl7RhqmCzJW83KtB50LlINjjc0sMK+BrcEPO04rWdDCbwI
	 r9CdbaxHP1C/HbdpqRSnfSHsyMxdphoedzFwz0Jq3kCxFlNAp8wZSKfq4ecnIpAIWal8F
	 qSyjxVUxzA9vE3FmIQfV8cjlZ7yWjJeviCw1jVd8KdLJUKaRzaBkHXJjk31WnudyFmQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=decora.kinex12.com header.i=@decora.kinex12.com header.a=rsa-sha256 header.s=default header.b=GIHFFL6y;
	dmarc=none header.from=decora.kinex12.com;
	spf=none smtp.mailfrom=decora.kinex12.com;
	arc=none smtp.remote-ip=209.182.203.53
Received: from ded3700.inmotionhosting.com (ded3700.inmotionhosting.com [209.182.203.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F8441F01562
	for <soc@kernel.org>; Sat, 12 Dec 2026 15:22:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=decora.kinex12.com header.i=@decora.kinex12.com header.a=rsa-sha256 header.s=default header.b=GIHFFL6y
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 3F8441F01562
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=decora.kinex12.com
Authentication-Results: smtp.kernel.org; spf=none smtp.mailfrom=decora.kinex12.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=decora.kinex12.com; s=default; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID:Date:To:From:Reply-To:Sender:Subject:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=/GSw9P7djNcnndyM/6y7esHwCTsdjY67/VXKVj56FfU=; b=GIHFFL6yEDVqLU+O/zD7mr8zD+
	t/aWG0gTmJhvTCoNiQEjXRR2xDBOcLI088o16GRb8RREgdbWJ8Et3lQdIy3SaS5l6+I1Fz+nV9mKX
	PlhsyE58VybBcYOPjAUgy5vZy06nxAiQLYCXlowQ2yxXbwa5KYsenIHHXioyfOHTlYvSQ3LoTFZ/w
	Y33EDk2RF1641hoONtOrfRp4S3e4si+E/Tt8VhmKnjFOksqVUHxIz0Fyc6u0C70Rv1VQN7SEz4SNq
	CKnjVpLoDnSaIsU8uHCYkhF4yd9UAyjtV1yjFwpP9PyC4AiacoVf0CeYNK/VcTGHytdKW2VxVaEcX
	n9bDaeQw==;
Received: from [104.234.53.19] (port=15719 helo=decora.kinex12.com)
	by ded3700.inmotionhosting.com with esmtpa (Exim 4.100.3)
	(envelope-from <hosting@decora.kinex12.com>)
	id 1xcOvU-000000002nz-3CBz
	for soc@kernel.org;
	Sat, 12 Dec 2026 07:22:21 -0800
Reply-To: maria_elisabeth_schaeffler08@aol.com
From: hosting@decora.kinex12.com
To: soc@kernel.org
Date: 12 Dec 2026 15:22:18 +0000
Message-ID: <20261212152218.2A48387EA592A82E@decora.kinex12.com>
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
E-Mail: maria_elisabeth_schaeffler08@aol.com
