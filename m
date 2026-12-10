Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909119;
	b=Ukqm7sdF7kmKAyULPFZsSetUMiPdbh+NPO//rEL3VwRZgQRBc1KblsaVx2FZ+9dSbpVb
	 aO3+48FgYrP1+L6OvlO6P0AdXu9EaC8Hprh7KJRYR/6ekwiRBov/coBJA4zCInqFFTnMI
	 IFM3+RDYwMFOxSxI4S46y14waTKEuFIkSzOL8BjLhStMYLjiaGaZGah/a9GPKy//XoyIf
	 OsPiJQ1mZKXLnBudGOP55Kd613+QWhsguR3rtSpW85+4n2pcuISY+H+4gM6rxra48k4S1
	 k+ygJhr92IfwMZYwDZ31TmAjD14KyBR6hkVBeIzoT1/KLB2fO8r7atDPHR2BVPc7QUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909119;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YyprmJgsDWe4biyzkFjWyoZyx2jiSVWKFyQHCjRxk/M=;
	b=uO5qOpGliY8Fzxd/vR9bOQNFyvNbqe0GQDCDGXEdKRv+xNZy3Pyhi3PzsDHmPmfadoeS
	 xf26OEl+op5/xG68QKi77tT5QiMdKnEoHhQWInkEb/wmPv4gL9iTLpa3BH69cllNyQf7Z
	 gkathWqTQEs9WLq9o5ND0pDbLq1+sQ5KKsIibOEsHtz5W9AadGpDdvp9DcHsBHsXrxVD2
	 Tyviy2me8ZqrcnLLwcgBwbJjwydKfTKD/AmEcO0to990PvxeGM73chuUApmhlvYqrUQKa
	 QNioyrtvAd5Z6NP7F3h15vbYLShD7MInaOkcsv1Nj5s6A3OZXrSacRDl4CwAjpnJVWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVxk890t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB01606A31D
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 13:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVxk890t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4170E1F00A04
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 13:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909119;
	bh=YyprmJgsDWe4biyzkFjWyoZyx2jiSVWKFyQHCjRxk/M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CVxk890tiL1YHnPKPiOM/Lam93ix7+skNhhdLzM7rhOTPwiyLqKCAHeTynkCFDJe5
	 uXfhbkb/OoC7yjjXNmMiHzrK4E0BDb/PXO3MN9fjYXkMalo3AtHGz9pe5ZcCOzor1t
	 E1FbjSemKcK9m/XdXFSdQL6jSbZRt5+pIi2SScntyr8bnEkuLLWE6cX3nr8Y4VEfCw
	 Jt4xYNTZwfyF0yVcq3SgfclONdtPrl1IC8cPf6PLBL0PG0vbYYYANsl1ctnzzqLTNP
	 INi2sermFA/iMHZAOZ3ubMpvjx7Z9FuP9mYBtNscjVeahU2ATk2NO1JTJFvjSvzmh1
	 jio5fSeC+sLgw==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a8c2268eso1815559e87.0
        for <soc@lists.linux.dev>; Thu, 10 Dec 2026 05:25:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGr5N4AeQec+vghxEv2bqfEds3iUjDtr+vegl/0F9cUjc7ZQsG+YgGFieQLxnb0MVdvvlc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGPePGWgHFiFp91gByT37ANVRTCUmy+qagkCIM5Ybiuyuj9uHG4
	hSumok6iAIhyxI84bQKaJtFiTE7bzyxy1J+nc9QvdaI7RSPFREps6QFkLs0fnm3ftmWTt9dfqJL
	t9FMFiNboLRzFjwtJPJTyxqtAtIONbiY=
X-Received: by 2002:a05:6512:31ce:b0:5c3:97bf:f3b8 with SMTP id
 2adb3069b0e04-5c3b4b7a400mr1431091e87.47.1796909118067; Thu, 10 Dec 2026
 05:25:18 -0800 (PST)
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201132243.3299893-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261201132243.3299893-1-202300460064@mail.sdu.edu.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:25:05 +0100
X-Gmail-Original-Message-ID: <CAD++jLkGS2D4r63rieNrqS7XWECfOXMh19XF2FV7Q_bpOsjcfQ@mail.gmail.com>
X-Gm-Features: Aa3M54qf-LQeD2oY3Z2GTD9xmqzqmQIfb3WKDOR3_Cg8xzAdO8HTFF6Oe5Z8rIU
Message-ID: <CAD++jLkGS2D4r63rieNrqS7XWECfOXMh19XF2FV7Q_bpOsjcfQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: spear: plgpio: Unprepare the clock on probe failure
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vireshk@kernel.org, linux-arm-kernel@lists.infradead.org, 
	soc@lists.linux.dev, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:23=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:

> plgpio_probe() prepares the clock before allocating the parent IRQ
> array. If the allocation fails, probe returns -ENOMEM without undoing
> a successful clk_prepare().
>
> Set ret to -ENOMEM and use the existing unprepare_clk path so that
> the clock preparation is balanced and the allocation error is
> returned.
>
> Fixes: face7c04b030 ("pinctrl: spear/plgpio: Pass irqchip when adding gpi=
ochip")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

This doesn't apply to my "devel" branch for-v7.5, please rebase and resend
unless someone else fixed the same problem already.

Yours,
Linus Walleij
