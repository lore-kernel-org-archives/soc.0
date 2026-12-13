Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797153160;
	b=SOMk4VAVapGx6r3c/B20+L2QQliUhtDCSymkkY+YDv2ATVUH9UoZ/AXlTrUgxKkOVQBq
	 MKWhgLnW8loTf6biLAXhGd1UeInk552SZZMjl871ig7Ed/SYvEs6WhZDNnrsIhN+4s6ko
	 eABszrrtm6v1mhnFb2EefxjiIc70nQEJxdTx19afFjqShxJEhHOfvzMwhtziH27uHUC0D
	 talH8vnBndBxjb/zDqRlNeO/a3OoPQwR6/F7f0uJpJPVFs0I5Y4W/wuXa1RbwjNOyZO46
	 C8AXKfe+gYBZrvQ/sTnjRGhyzfdZbaRAxgP3ykTRHY9f+Od57irRev1MBNzjfvVAG7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153160;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 Reply-To:From:To:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender;
	bh=J2V8cM0a2e4X7SnCrfkL5IEslgcoVXOoWyQKTSwWEb8=;
	b=coLYKGgcJwVombU57G+wxiXNHcjBXgXWybV2WqM0SVtBm4Sjbh2hq4o6gIYm6OgUCdZM
	 woxlN+HGU7vMCTFKtgbMIxi+BSyKFDo5+bIFjiNKh+tw6SARZw57B2IUBLjxXwJbhAKxy
	 DOodTSDNOXC4S4xeKqP9OFqEPoDOjYKbGB9X8ZaXtqnpOY8yrRoKZCt/XE3+ha5P2+sBI
	 eENAbUn6fUZqMQRaOPY2oTAuPPNDjeBgdQyxdEzhjFYswtVdy2dVonyPFNZT+GesiXGmV
	 t4MPOuIZkCRV3muluMhdE6PxUArtXNHQucoNFAZnNX51m0TyMvCHRFLaYj8Q9P7DjOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=decora.kinex12.com header.i=@decora.kinex12.com header.a=rsa-sha256 header.s=default header.b=VfziOUzg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CAD606A31D
	for <soc@lists.linux.dev>; Sun, 13 Dec 2026 09:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=decora.kinex12.com header.i=@decora.kinex12.com header.a=rsa-sha256 header.s=default header.b=VfziOUzg
Received: by smtp.kernel.org (Postfix)
	id A9F7D1F01562; Sun, 13 Dec 2026 09:12:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.182.203.53
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797153159;
	b=wgG9tJ/mpeMem+zaKhvAzcrv7NSDRshZUssSWULt5Mw2N1BXHvMkVOUUkZEZxV1O08lG
	 t8LfOWwYvxwxvjkP05ZWPGomyhvruZGvloTJQ+rgB8rpko5oRorEqKiaBP129iM8hIkfN
	 ag6wO1Yn6Rw4Dyf3vdQsCTssIBFGjAAMrD/mGTyL75hiDzIFEE6nsEMjrV93VGznLqHb1
	 3V3a4NASbHxn2/+XyhDR2gsMti/xLeLnGcirk53EmO0CoOEGJ2vGRjfXQqzBbPNiBbUyp
	 B3KNOp6bGwNeQVpHpMJnErv3jTZ+Ve3pRPCjpS6d6UaWecBu6CVq4QuYpWWedJGhuag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797153159;
	h=DMARC-Filter:DKIM-Signature:Received:Reply-To:From:To:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender;
	bh=J2V8cM0a2e4X7SnCrfkL5IEslgcoVXOoWyQKTSwWEb8=;
	b=kL8O5pUfWiat6QyNvI5qse4kDpnLhdEczpEBMi12zl5S9BrtFDGfAGXlIho/03Ag61DP
	 AJj1LlaLEQ5qk3rkYj43p4C6EjlQz6o2kV2MFLXtjlqrqcc66b/4gn5a7gzywnZq8pMUR
	 X5BUqxLugvlNabSoEwpj6ipjj9fU99oQLp//anktVtqCDD6CpewhoohHCo7gJnEq0iwFV
	 JqeRE5fbMpHc7ymJoJAh9uOEbUkTIyE639zoMoD6Bde8pX14MOyaec5QyyMLAJHtCj85A
	 jCiTclujfPkf/00hpATD4aie7FKaofwYorMm6y1Nvf8zaMaVytOLovTGNTvtZuIRD7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=decora.kinex12.com header.i=@decora.kinex12.com header.a=rsa-sha256 header.s=default header.b=VfziOUzg;
	dmarc=none header.from=decora.kinex12.com;
	spf=none smtp.mailfrom=decora.kinex12.com;
	arc=none smtp.remote-ip=209.182.203.53
Received: from ded3700.inmotionhosting.com (ded3700.inmotionhosting.com [209.182.203.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A20931F00936
	for <soc@kernel.org>; Sun, 13 Dec 2026 09:11:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=decora.kinex12.com header.i=@decora.kinex12.com header.a=rsa-sha256 header.s=default header.b=VfziOUzg
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org A20931F00936
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=decora.kinex12.com
Authentication-Results: smtp.kernel.org; spf=none smtp.mailfrom=decora.kinex12.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=decora.kinex12.com; s=default; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID:Date:To:From:Reply-To:Sender:Subject:Cc:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=J2V8cM0a2e4X7SnCrfkL5IEslgcoVXOoWyQKTSwWEb8=; b=VfziOUzgQrINWOFQzAZSLQ3slF
	baup7xq4+AD8RmjN94fQwlHkxq+8KMhN+zjn7J8VDnA+ePGkbiMTvw9rbrd2Svdel+aQfW/BDoru2
	xxkX3I9bkCYd3I+cD0UsrziJBC40uIkyfDK4Am8+nRXzkqaGdwbEWUgj9uPzteR+cN4YrIxYhr/Xq
	nOcO1NzfGgTAa9TyiIDWbklj2eoM9JXplrmHlo+l68KxOEsBthxnOwDLOGMdk/W4J9qE9l++ZDpw3
	NxsAkSge/AvFwpwnlgvMkZJE2Q6RznkYlSNTwcwKDx50t1HYprMCp6FyULWN9nRK5IS3AvjRUu/eB
	meb8tcGw==;
Received: from [216.73.160.166] (port=38535 helo=decora.kinex12.com)
	by ded3700.inmotionhosting.com with esmtpa (Exim 4.100.3)
	(envelope-from <hosting@decora.kinex12.com>)
	id 1xcfcG-000000005EI-416K
	for soc@kernel.org;
	Sun, 13 Dec 2026 01:11:37 -0800
Reply-To: maria_elisabeth_schaeffler08@aol.com
From: ''Maria-Elisabeth Schaeffler''<hosting@decora.kinex12.com>
To: soc@kernel.org
Date: 13 Dec 2026 09:11:34 +0000
Message-ID: <20261213091134.CC52B5C23B64AE3C@decora.kinex12.com>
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
