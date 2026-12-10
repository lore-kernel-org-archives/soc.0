Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924266;
	b=jSlTbPnNfLN6g06EmCl2pMG2B/6wLkRT7fczhllhM4vcoXxpqx2GvRvwiKHCHiF9lie/
	 MVl80OtnQVCCOiM6NIWLJTg/N7PDjTN9HqLuqSzjgrWgjzlAvtNqMRhzHGwyHvleyC/5P
	 Lpfg+hy/emS8JUfODxrgYLiFGLJ2YtIy0HuLSjkRfjwM5dArbKNbPjiPAXPmPczGcF9w7
	 GIEYCMXDR9d4pIJyY419t+2X+jSgfOFAPaHS1zmn/ZyZHW+EQ5msB6K5dFjym2y3I+qG3
	 89578y/W/xoVHzdJwjjaJf34S79Th3+ZepAf1o+AEdgcGxFN4RwfMkVrlkvkbNfxT/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924266;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JjiDeir0sJ/0X9nEx9Ay4KUcCqX1Xe1mjYtrFVW8NK4=;
	b=Et0FbCa8PGHBCxLJdyrb0q70FwyGudvT6FL8ii7l/PWvlPsCrH/jHJl3dK3oSzXFXHbh
	 TYKa9aWdKCHHpC5JYQeN9KdAfSXUPzBAb6kgBdLAt9Qhe6WrNlOmHatODHM49/AWzJcZP
	 sMchZoqQD1+T3Oz687rKqDzT8nciYaOqYBIfX34EG+Q1VEypE66WS1hnF73w88DMNsSnK
	 OCIHRGHyWHU08bEPpMHjopqxBHBTl9wN8kVi4T3gSq6hNI8Rlp12OEi/H8Ce9c0XqT7j2
	 k2xPm/jra+ioCkghfRe6E/zBrPy07ugvZSPhtV8DN0Fcm17CRTOaEXhpsC6gO56JNoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VC4X8zuw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4515606A32F
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 17:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VC4X8zuw
Received: by smtp.kernel.org (Postfix)
	id C65CB1F00A1A; Thu, 10 Dec 2026 17:37:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE6431F00A13
	for <soc@kernel.org>; Thu, 10 Dec 2026 17:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924266;
	bh=JjiDeir0sJ/0X9nEx9Ay4KUcCqX1Xe1mjYtrFVW8NK4=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=VC4X8zuwUGtsUtGTLyV6BnvngU9u1ioIdIA3Yizx1J+mGpQQb9abiHsJPn8JTHfvT
	 +HitjdC3nDbESeaF2iodYGEV8BxQr6T1H2xPtCFiKgtbW2chBfnEfvQ62BzLbjIZHs
	 fp/Yshw1HctUudqlmvAbzhhSWKOh/DqEgQ+WSz3IdZIk6gWTZAxtRi+d1atlKF+OXp
	 7DHQq4DaDLT/YvVfz45+P3Em5xFOo3F2ueoeiWUD9VSayJbgp/Az8C5acEbFzDUWBl
	 yAnoGd6wGi3vWnGDhneiBYPZTrEPESO+t2AV4QsMSIAatvXhIoYSU/cOqY9uLRKWdb
	 TrGZKa8D4jayw==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so693741fa.3
        for <soc@kernel.org>; Thu, 10 Dec 2026 09:37:46 -0800 (PST)
X-Gm-Message-State: AB4q+uElZZtb2ZpGazQPHAsHqGdBS0BQ89LVeIHDxip+XJTn67iStK2C
	maUOEgA+p8B+J0P0Xzf7q8IGZ2FLmz6rxKwXVpiGwh0UEVewUSlJgSeqrxVGYXIa7ZMGqPcea0e
	lFjUBbX7Z/rapmTDC+294Ua+l48N2qoE=
X-Received: by 2002:a2e:a99b:0:b0:3b0:2810:8c63 with SMTP id
 38308e7fff4ca-3b0447fd125mr15219921fa.13.1796924265138; Thu, 10 Dec 2026
 09:37:45 -0800 (PST)
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210152926.355111-1-pmazzini@gmail.com> <20261210152926.355111-4-pmazzini@gmail.com>
In-Reply-To: <20261210152926.355111-4-pmazzini@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 11 Dec 2026 01:37:30 +0800
X-Gmail-Original-Message-ID: <CAGb2v64f8h56SH2D5JrpdHiczDy1q4=CUW4cyNHeKVT3_P+zEA@mail.gmail.com>
X-Gm-Features: Aa3M54qePlwOLV0hn080-CwwQ7yzzANRWqwwEDfrnHiW9jEfRpCfGByDq7ZaE3c
Message-ID: <CAGb2v64f8h56SH2D5JrpdHiczDy1q4=CUW4cyNHeKVT3_P+zEA@mail.gmail.com>
Subject: Re: [PATCH v5 3/3] arm64: dts: allwinner: a523: drop the PA GPIO interrupt
To: SoC Team <soc@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Andre Przywara <andre.przywara@arm.com>, Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Dear soc maintainers,

On Thu, Dec 10, 2026 at 11:29=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.com>=
 wrote:
>
> The binding now lists one interrupt per implemented IRQ bank, and the
> A523 has no PA IRQ bank. Drop its interrupt.
>
> Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO inter=
rupt")
> Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
> Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>

Could this patch go through the pinctrl tree together with the two other
patches?

This series is a DT ABI breaking change, so the three patches need to land
in the same release. As we're close to the release, having this one go in
through a different tree adds coordination delays, raising the risk that
we actually release a broken DT.

I have no other fixes for the current cycle.


Acked-by: Chen-Yu Tsai <wens@kernel.org>

> ---
>  arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/=
boot/dts/allwinner/sun55i-a523.dtsi
> index 85ef492ffeae..fc4d714a96ea 100644
> --- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> @@ -129,8 +129,7 @@ gpu: gpu@1800000 {
>                 pio: pinctrl@2000000 {
>                         compatible =3D "allwinner,sun55i-a523-pinctrl";
>                         reg =3D <0x2000000 0x800>;
> -                       interrupts =3D <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
> -                                    <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
> +                       interrupts =3D <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
>                                      <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
>                                      <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
>                                      <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
> --
> 2.53.1
>
