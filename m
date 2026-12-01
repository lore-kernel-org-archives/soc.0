Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158110;
	b=xghGjteF22H8zjSQ5sE6Q7WqfIrQlAvmE7jP12JVEaKhmYCZ/yM+K7PFDTeET0OOkHcd
	 TIsRzM7x2tEIO+90DkEAlE0J5G3DswYfwT9kwc5Dkc9i0cPpzlfhkFMsmnu68PwfLYqRx
	 AUaaMmQ9UxgBoRkkfU/Rdhop7gTnjnWenf3peuFngqNKhxnmi/1vwyLPGG07D9YPmiSA3
	 HDC4JK1qKpvRw7ciXbX1anOBBiVlMTXlGQRPppinb7rlyKXWVCWN8VGBWpXHVXF+TjxlE
	 isGtFndlgoVWP7oa54CawxRgyC214Eu3YwIp6uN570hIJ9SycGcVr8rP15n+SwYBqGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158110;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=96CY1hrsEhzm5GzUZWCckFGStpMlOYUOEcGGp9AYKik=;
	b=Cbt2X/cB1WAqoYhuSfqbKCkZhKBeOEwWeMPnoZ5VBjO009Ey0FBh/E8lF4zyJfHkP3Jp
	 X6YwygmmWlYtHs2wVnP6n/wFr3YOgCFqreHpHYQqXm6qAFnHilUz6+wA/HW6dvQHMpd1g
	 iXkpzKE+Pl/ybsV2b6B774CuOYUW/SBBospqEqzD32TTW2Re9QRjhPWASuTpbImQ20jzc
	 j2H7/DuVZfHWyRKoZ29utBdYFC+vVS07mM533dlgVJiggnj0jEMi2tdeDdOn495Vx4OgD
	 Z1GGTC1XDjpYb1RZ5+bCMAl87kZSHuXln/0xAAjFlGBpucfbvdwjCR1VlRgANB8bk9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8JTa3vl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A4C606A320
	for <soc@lists.linux.dev>; Tue,  1 Dec 2026 20:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8JTa3vl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C72E1F00899
	for <soc@lists.linux.dev>; Tue,  1 Dec 2026 20:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158110;
	bh=96CY1hrsEhzm5GzUZWCckFGStpMlOYUOEcGGp9AYKik=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=W8JTa3vlQ3gwhztdE3xAD/GyBFy2Ax5vIcY9Si2E71nrn1AFqV8K0Rk92Fv2cvhd1
	 qSBDjwcpqeIFlQtoW6/aZL7kgFvPIGqeMlgcilyoer90uEEpOzMS7GCmQl6l4hhPl+
	 R/XQFrvoTlWA6D+f8vX54A7wlhIBOkhR1v8n2/GBxiggIWhXkmyKAmoK9hM/Cl0fgx
	 fJ6SYhogxeOUjtl8Xdhrujp2lctb8xizPFV7YczhUCNZ5NrFIqG2vet+Ezls/jSIbG
	 cT6tmqhJaQAnqph0kU/u5uuvb2jaK+RHR2mS1CYDK+vBsW3tIDmMnrxt40EuBt/DGd
	 FTYjjaQPVfvjA==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c14f7768acso10060750e87.3
        for <soc@lists.linux.dev>; Tue, 01 Dec 2026 12:48:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErExU1KpPMzR4/m1oqvcKZSO40OT3f93xJekqZy5lRZsvSADenSGuxGt45MnKm5TflVra6E=@lists.linux.dev
X-Gm-Message-State: APuU4Z8SsjTp9ZlygflYSGocq0gs8w/zt45R7xaTwuE4sqttpDyRtIZc
	NkiPnuC6cBzmWzWQnpxpDKCi6ZVagITxaj/HlOWneO2OUbUPo15OIIBaQjK/VLV3N7+uQtYM5It
	CLFpqSVEYEVYOPalPCKNWp4qrcGQDBsE=
X-Received: by 2002:a05:6512:23a0:b0:5bc:ca83:1fc0 with SMTP id
 2adb3069b0e04-5c1bc84e614mr11418341e87.60.1796158109057; Tue, 01 Dec 2026
 12:48:29 -0800 (PST)
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261128110232.875407-1-202300460064@mail.sdu.edu.cn> <aw03A1WWQLtpFwuz@vireshk-B250M-D3H>
In-Reply-To: <aw03A1WWQLtpFwuz@vireshk-B250M-D3H>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 21:48:16 +0100
X-Gmail-Original-Message-ID: <CAD++jLkv0iJmYKqw1vN87qLEWgkmsm2nW_0jw1ckoLUVS50kQQ@mail.gmail.com>
X-Gm-Features: Aa3M54rZWpwaZDFylaeLnBxXNTUznXNdAWdFV9kfrK-CWOWUIazFpdSGXk7ORaQ
Message-ID: <CAD++jLkv0iJmYKqw1vN87qLEWgkmsm2nW_0jw1ckoLUVS50kQQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: spear: plgpio: Unregister the GPIO chip on removal
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>, vireshk@kernel.org, 
	linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev, 
	linux-gpio@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:42=E2=80=AFAM Viresh Kumar <viresh.kumar@linaro.o=
rg> wrote:
> On 28-11-26, 19:02, Tian Xuechen wrote:
> > From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> >
> > Device removal frees the PLGPIO state while its embedded GPIO chip
> > remains registered. Use managed registration so gpiolib drops the
> > chip first.
> >
> > This issue was found by our static analysis tool under development.
> >
> > Fixes: 604bb7da7780 ("pinctrl: SPEAr: Add plgpio driver")
> > Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> > ---
> >  drivers/pinctrl/spear/pinctrl-plgpio.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/pinctrl/spear/pinctrl-plgpio.c b/drivers/pinctrl/s=
pear/pinctrl-plgpio.c
> > index b5fc76e114be..b17df26c82b1 100644
> > --- a/drivers/pinctrl/spear/pinctrl-plgpio.c
> > +++ b/drivers/pinctrl/spear/pinctrl-plgpio.c
> > @@ -612,7 +612,7 @@ static int plgpio_probe(struct platform_device *pde=
v)
> >               dev_info(&pdev->dev, "PLGPIO registering without IRQs\n")=
;
> >       }
> >
> > -     ret =3D gpiochip_add_data(&plgpio->chip, plgpio);
> > +     ret =3D devm_gpiochip_add_data(&pdev->dev, &plgpio->chip, plgpio)=
;
> >       if (ret) {
> >               dev_err(&pdev->dev, "unable to add gpio chip\n");
> >               goto unprepare_clk;
>
> This driver doesn't have a remove path at all and can't be built as a mod=
ule and
> so didn't use the devm_ variant.

The AI tools have found the unbind feature in sysfs
and is now on a mission to fix that theoretical problem
in the entire kernel :/

The commit message should specify how to provoke
this problem.

Yours,
Linus Walleij
