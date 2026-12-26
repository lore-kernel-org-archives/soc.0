Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291730;
	b=QEGnTIdw0xxVTWJ4Uh1r1/dkCcqZRlK+z3iIxEgwL3bjhX0EgKw0F2QG4jTvZoVnT6r7
	 D/OhdOmeVcDA1/b1ykjMpdIaeq8njASVEnKPaMCFifiAMT/xZ+iH/JQCnJK3KODsKfzHd
	 4hRGlfIAvgMkw3kBjF6InKUWLih4CWVajocEReK2EEfwKbEWQOxkGoAM9b7NJH5ZXbXQM
	 ZpTfo1rmnJNG0D3VOuOWC/Sk4tr9f58HaT63Kl27c4+Ouh+z6bxLY+nfR77uyFImqqQzn
	 FCF3jsP1cbdWSWpBf53Mwz76pvKbTTlzdaHCbSJczLN2eb2QrfqwSt4Ie87qcM18dNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291730;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9l5Vq/+42GZX0yFDQFFS655EkgZZaErmJmwhgNnb9No=;
	b=SxUwVTjORQX4AXIbBwZxekI0AeX1EyyNUfpABV9uVLP4IBlGIxOpyR1a8yBF9KU8gVlx
	 vx/WAgf37kC3dB/RurUK7fCYezIL3DkMOQGRn24aVvgSdDhSBtmNUUh47F9EJqnW0j6t6
	 3JtQB8lTZ60C1Ca02G/6BkuJvNYwhm+Wu/Zk1kcfHcZUteg74FLcvipbv6oSNe5dxl88J
	 KZ+d/UEnkqWyQuj6Ut8BZ3zLBZzS5NvidInSyJ9JWa/P9wwYsG+/22cw2PWs11/SYvjWT
	 SDS8nSJKDA/C51E5a5l22nRE7WgqBGOwowWCxg5ZSHD71Cz2hwx1COg9uS/QqhKAEMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oj2Rkf2W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65593606A31F
	for <soc@lists.linux.dev>; Sat, 26 Dec 2026 13:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oj2Rkf2W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42B091F000DD
	for <soc@lists.linux.dev>; Sat, 26 Dec 2026 13:28:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798291730;
	bh=9l5Vq/+42GZX0yFDQFFS655EkgZZaErmJmwhgNnb9No=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Oj2Rkf2WGflhnT1G0w3AVhKMVid/Danak07p83kMfL9MZvWz/pwKmZrxjcHt7GUo8
	 KjQ/6HnCxMeATMmRNpJKr8JXcWh0o6MXs2yYpA1pQnBPW6HTsIrmVJwjbCEerLMLcq
	 Iq3dfm0mWK5Mxr09U+gwGLuEyvmbsOatv+YbMzUmGLcvo9qz0mO/BaUljAbX7yJpZl
	 qU/fEm7sv//PrbHSWqVE8nnM4DVnEs/dGE8pzs7nzVsM5/EMG2A/vwgScOnlDauzqS
	 KrA/gME15zBSQDTOeT6H2rwAB5Ze1uKv90Q89+gKJ65V3pjy66aCNQ0MqxEFLuD907
	 0Fg3clM9ZTY8Q==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c5c37147b6so2343210e87.2
        for <soc@lists.linux.dev>; Sat, 26 Dec 2026 05:28:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF+CRPzbOsoixT8imGWQ776cnQ6huRpkUlY4yoPCuG0qgQTsWjON+uIIXua32g0YmAkt3Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uHVNnN7UCQddiY7hn873MnCgy3pau4ksuBbxpuk28JWwklEDu1x
	vuye0fmCzxBTociN3a8pfj0ZC0tmuoa+EYcQjk210tZjrvD04ev2iaiUOtSmsCagI5aP/+5b07T
	p+uhwQuve3e8dccYqR5S1REJV/twzng8=
X-Received: by 2002:a05:6512:3c9d:b0:5c4:fead:5f44 with SMTP id
 2adb3069b0e04-5c5a4013623mr3362815e87.57.1798291728995; Sat, 26 Dec 2026
 05:28:48 -0800 (PST)
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261224-arm-lazy-preempt-v1-1-979aa0a0a7e3@kernel.org>
In-Reply-To: <20261224-arm-lazy-preempt-v1-1-979aa0a0a7e3@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 26 Dec 2026 14:28:36 +0100
X-Gmail-Original-Message-ID: <CAD++jLm0nWCBT898LJe45mZj212ereC8Aq42CxcoKAgsnbthhw@mail.gmail.com>
X-Gm-Features: Aa3M54qerit4A-9cMcrBzOlQrdeV4jSGdi_IXA7XTN4Io7j7Go4qJw8hgXQBKg4
Message-ID: <CAD++jLm0nWCBT898LJe45mZj212ereC8Aq42CxcoKAgsnbthhw@mail.gmail.com>
Subject: Re: [PATCH] clocksource/drivers/sh_cmt: Start CMT1 early on R-Mobile A1
To: Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Russell King <rmk+kernel@armlinux.org.uk>, soc@lists.linux.dev
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-renesas-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 6:20=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:

> On R-Mobile A1 both the CMT and TMU drivers register at subsys_initcall()
> time. With PROVE_LOCKING enabled, boot hangs in the RCU Tasks self-test
> at core_initcall() time. The first grace period can sleep for HZ / 10
> ticks to recheck runnable tasks, but no timer interrupt can wake it up.
>
> Enabling lazy preemption on ARM exposes this with the default preemption
> model. Full preemption already triggered the same hang.
>
> Set up CMT1 in the always-on C5 domain from timer_probe(). Register
> the clock event at early_initcall() time so that the delays between
> register writes use the calibrated delay loop. Reuse the running timer
> when the platform driver probes and attaches to the power domain.
>
> Fixes: f5b2b08e7157 ("ARM: 9529/1: enable PREEMPT_LAZY")
> Reported-by: Geert Uytterhoeven <geert@linux-m68k.org>
> Closes: https://lore.kernel.org/CAMuHMdV0dGTFA08beu16LNS28RHYY6yDjjmuC42r=
P4izMTwddA@mail.gmail.com/

Forget about this one, I sent a v2 in a series with other Renesas
fixes.

The idea to initialize timers at subsystem init time seems to be
confined to three Renesas timers and frankly I consider this
a bug.

Yours,
Linus Walleij
