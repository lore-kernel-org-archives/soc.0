Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548804;
	b=0UYjVMWanw0EEdLEhpnBas7IWCoe5jX+WF0ww5DT8OjjdlO4NRiadgj4ItVaLdxS1l56
	 TGw8xrei7PvAIjXFuaSyfLbud/JNGX292RItJsvdNw5nNlhEPu5BHkCIMSr+2FYPb3Z4V
	 8O+1czKwFk/EVjZMXTGgQKgrF/DngGY6po+Wxq4H3GTqPgxJbrDBYp9FiClveLjWhTZy4
	 F87Hd1fSoDebjO5D2PWPi6QfmS1v06IfhZENvl+2C6fZo55Ihgljl60HL2oDwpdNbaKAT
	 DH4j09TPvTz6fzKZyeheny/u1NmoXQFc+pRD/2S8I1xO0DvTePdPk1u+AxAHdclg9MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548804;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bocUwNJZCMa1JtT2Sq5oBDF1yXaug4T4AvB7YUdr/Wg=;
	b=hPvtarB9RFCn7kpK7KjV+lvIYPuHrK4Kje+49gC+Ko0BpUvIFNq9/4fvshZ3cJWtJrtl
	 IXk/k2RN87S/Xh/vx3C4N1v/LbCVLEOmXtqYCVR34ZfsveLEOW3T7Lb7x3pmDJZm6bivx
	 +jT9znSu32Ft5R2C3faa6qShrbArRLRO8tBCKTKlzo7tBL9fDjfrt54/0NQtHuecSnlfW
	 3SdX1tvt2FACKamdYN1L0FTCyZABhzsAoMvH7Z4A2ARnmG/Zh+Dh55ZznoSDGCiow+SzP
	 iJ8qHo3rCCoS5RHMLdWSAKw9zn1u2pNB6CWW4XLqY3/vG2m2tZx/+fmbc4vJbfde0Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U/ck5Hgu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F17606A323
	for <soc@lists.linux.dev>; Thu, 17 Dec 2026 23:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/ck5Hgu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78A821F000D9
	for <soc@lists.linux.dev>; Thu, 17 Dec 2026 23:06:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797548804;
	bh=bocUwNJZCMa1JtT2Sq5oBDF1yXaug4T4AvB7YUdr/Wg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=U/ck5Hgub7QJuIx7DFlH2x5jk3Ry4MvcJLCUai7Ngaci2OSYoo2qM/F8OzbZUrTsq
	 wxblg+klukUAlismxp4/hOcLsRhaTIWxMXvlnrizIYw/1K5Zg8a8ZBitc67gRBXZkL
	 ZKCKgvkuR015EuX0Q9av9B403o7s67yY9ByOQCCmheBGb3V8pXMQRHsF919wIrpKmY
	 JU1xsDyitzGaiFmaZALk7ss7Nh89lLm2HRA7YzTPG+YBTmMqAiMLGEi3hQ/lJkrtJG
	 pUY9WQ+pgeG6LfZg9ij3LiHxC+mqpVjgbTO6GuDCc/nFPCkk08B0HdOQFN0+aIGCu0
	 J2ORwfGvS1VUg==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so13267291fa.3
        for <soc@lists.linux.dev>; Thu, 17 Dec 2026 15:06:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGPMn/f3Ije3V/zcRPcMGWhIHLHSDlqmAtok0R5FXPLAgGde2nGPlKhbHMLcrIWPo0mKv4=@lists.linux.dev
X-Gm-Message-State: AB4q+uGqaG3NHsEZJL3oNEQ8zpE5b0a03CBVmifHr3pcIPPaNyWsoOYQ
	sBWZINYbhyEqa4mbDYNJCRF5sj7TR4GRacC/ugpNyyxN6085RMWhh6IldjqNnUuFTjglvfmVeRE
	GhFPqcEb/s3l3RSpAkyAbpN4X7hgmKEg=
X-Received: by 2002:a05:6512:3c8d:b0:5c3:97bf:f3b8 with SMTP id
 2adb3069b0e04-5c56cdbd57fmr52663e87.47.1797548803204; Thu, 17 Dec 2026
 15:06:43 -0800 (PST)
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <a4Bb3WfUsCMfqR0P7elZci3TMEvFeeFPUo5xFha2LM4b_MiL3aNqQSl7ukf4wxUQEpS3l6mjNJYTKhcarvasRfLai_jBwTZ3rwyPgnrW55c=@proton.me>
In-Reply-To: <a4Bb3WfUsCMfqR0P7elZci3TMEvFeeFPUo5xFha2LM4b_MiL3aNqQSl7ukf4wxUQEpS3l6mjNJYTKhcarvasRfLai_jBwTZ3rwyPgnrW55c=@proton.me>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 18 Dec 2026 00:06:30 +0100
X-Gmail-Original-Message-ID: <CAD++jLk4zFtkX0wYUqSCbGGB8fqvCYm=2f2SrgTZ9qMT8AZHnw@mail.gmail.com>
X-Gm-Features: Aa3M54q9QCB47IfbfhW3Clhrh2qqmoFpvw2B0vlJjOr9-dJJHUrqpO7-1RSLF2Y
Message-ID: <CAD++jLk4zFtkX0wYUqSCbGGB8fqvCYm=2f2SrgTZ9qMT8AZHnw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: spear: Unprepare PLGPIO clock on IRQ allocation failure
To: Minwoo Choi <binast.c@proton.me>
Cc: Viresh Kumar <vireshk@kernel.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, 
	"soc@lists.linux.dev" <soc@lists.linux.dev>, 
	"linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 2:50=E2=80=AFPM Minwoo Choi <binast.c@proton.me> wr=
ote:

> plgpio_probe() prepares the controller clock before setting up its GPIO
> IRQ parent. If allocating the parent IRQ array fails, the direct
> -ENOMEM return bypasses the existing unprepare_clk cleanup label.
>
> Set the error code and use that cleanup path so the clock prepare and
> unprepare calls remain balanced.
>
> An x86_64 QEMU KUnit test forced this allocation failure in the real
> probe function. The test clock prepare count was one before the change
> and zero after it.
>
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
>
> Fixes: face7c04b030 ("pinctrl: spear/plgpio: Pass irqchip when adding gpi=
ochip")
>
> Signed-off-by: Minwoo Choi <binast.c@proton.me>

Stray blankline?


> +++ b/drivers/pinctrl/spear/pinctrl-plgpio.c
> @@ -602,8 +602,10 @@ static int plgpio_probe(struct platform_device *pdev=
)
>                 girq->parent_handler =3D plgpio_irq_handler;
>                 girq->num_parents =3D 1;
>                 girq->parents =3D devm_kzalloc_objs(&pdev->dev, *girq->pa=
rents, 1);
> -               if (!girq->parents)
> -                       return -ENOMEM;
> +               if (!girq->parents) {
> +                       ret =3D -ENOMEM;
> +                       goto unprepare_clk;
> +               }

What about using devm_clk_get_prepared() instead?

Yours,
Linus Walleij
