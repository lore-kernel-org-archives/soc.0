Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910693;
	b=5beD08e5FoUvnOwkJHmx3BkTjA+l3Ax4s7bl2KjN6s6IGoVwe7H9Bx4OiOSX+LH5BOIi
	 r5+GMVtS/+dfLvdy3Vg6OZSitE1+55nF9HARw3SGs1WZiqoXn6RfttjikHuwotNjf/+qd
	 XH3rz4pAwm+/73y4J9U6fgcciFoMiushm2qWNEYxq/vYSNQqGA962ppyLF9MsqzBKra/V
	 V/1RD8rGoAeLHpm5cW0qdCCPEsavu9yTYv0WDz2Ge0T5n05t3FaJiz1oLfObNbJc3xJ8Z
	 nQlma78IFQh8tYcnoAikyr3O78KPrg+yq3neaLey0Cq58qYCIknWrqHh6sxwaEoC7Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910693;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cKWXjFuMu6mbOpfT08fgXIMyX9pEYt7AgxEXQPfNINc=;
	b=IwNj4m2ENbZJVCffD100JP9kba6lyrP106NBaQb5N21K2gY3h1RofqEUvkJBvxlo/o0c
	 u3RBxZFUFj7xlljg1k4xBqNR6KT3cntHwOXkfoV7dg/AY1hwqTV1jmOZJX/UeBz3UxgMt
	 Z2ie3g8qrhH3PBa3gkrmH5I7J7J4jeKVQtg49rq+Wckc5GFGfIarRSgeSZJhAKEQVLD6v
	 1doWXSukj1C2/peP5ViBgvDqxLnquEF0FMKVrdNgWjcKnRYraYGervTTt5uHzWIYxItrZ
	 odQqsV55/KQKPxaVhjHq/pCMCrvoNV6J+4YQEW7Kb71UIbDLJv3RxcweG9Ww2guvxzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f5/AGfUh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86729606A69C
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 13:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5/AGfUh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29C791F00A18
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 13:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910693;
	bh=cKWXjFuMu6mbOpfT08fgXIMyX9pEYt7AgxEXQPfNINc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=f5/AGfUhLqMctaBhvIldyHXbCeueIrhCNNw4QRucDgFDE6IErSvly/jX4xnD/xAU4
	 PZTIw8NE2GA6Pj9Z9gWPhGAGAp5p7mrEyrPElzn7CFiJvvbBbyvn3gzrMZ/m1uQeI4
	 ntdwL6YPoS8ka/VqSiSy6z7LkjiTCBsmbotX981+ewQIcX/N+JO1b4YhsPnQr3HqKs
	 oQPez80BjbuKmAFBGj8SMN8FaE9Jxp0cJKkeBbrdxXGIWiCR9o8eVbpRqJoRpSJphj
	 JpKeliuV2DSt/SGRvdiztOrYLxLNe3sqggKXIS6NoT9QzwCKU79pEjhSwkd7GFuQ0X
	 wbINT0fJGq8fA==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b02c6ae58cso15938191fa.2
        for <soc@lists.linux.dev>; Thu, 10 Dec 2026 05:51:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFenTjsVu79aGrHwfKgp4MsmvRTqAnagyiH5CdgdUugOvJqhB91WY+kPcxOGKsl7ZdtvXY=@lists.linux.dev
X-Gm-Message-State: AB4q+uEcfI7fUOOu193V2v81CA/bcjAdWntiHApYGshk+b9eswax5fnx
	FIBwZokap9MT7PRoKVtJnA/kQxKy5xVYn78voxptCVmAvDm1MFB3DaKtMoZ1jWGm1BS5jZ3AYFv
	l6Yraof2tLhjRiZJ8/KuPf6+PjnaRYfQ=
X-Received: by 2002:a05:6512:2348:b0:5c3:9af1:3558 with SMTP id
 2adb3069b0e04-5c3b4bc6424mr1479691e87.22.1796910691988; Thu, 10 Dec 2026
 05:51:31 -0800 (PST)
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1796227386.git.evan.zean@fastmail.com>
In-Reply-To: <cover.1796227386.git.evan.zean@fastmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:51:19 +0100
X-Gmail-Original-Message-ID: <CAD++jLn335W23mGW9J=qj70TomSf2m7dY8oJsby1qxd=Q0WEiA@mail.gmail.com>
X-Gm-Features: Aa3M54pJ20Y3MDNB_44b-MEVS2ZxAorrgOGCpbeZZBx0zR78xDjFbOM_fq72Q-U
Message-ID: <CAD++jLn335W23mGW9J=qj70TomSf2m7dY8oJsby1qxd=Q0WEiA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] ARM: Add initial support for the Novatek NA51089 SoC
To: Evan Zane <evan.zean@fastmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	arnd@arndb.de, linux@armlinux.org.uk, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, alexandre.belloni@bootlin.com, fustini@kernel.org, 
	soc@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:15=E2=80=AFPM Evan Zane <evan.zean@fastmail.com> w=
rote:

> The Novatek NA51089 is a 32-bit Cortex-A9 SoC in the NT9856x family.
> This series adds its root compatible, ARM platform selection and a shared
> DTSI describing the CPU, PMU, GIC, PL310 cache, global timer and UART0.
> A board can enable UART0 using the existing ns16550a driver.

What is it used for? Something display, since Novatek is usually
this display driver company?

(...)

> Evan Zane (3):
>   dt-bindings: arm: novatek: Add NA51089 SoC
>   arm: novatek: Add NA51089 SoC support
>   arm: dts: novatek: Add NA51089 SoC

Looks good to me. The series:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
