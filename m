Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797932322;
	b=PMATwQ0e6x6JQQ5mZxWlpStXqX8azEvYvF45Gv+hEaNkqcZC6X65iYcmltZM5pEKYzPD
	 CMtdH0BWHrK5IpmO4HwV7amSo2XI3i/m6zM+PyVj50FOkpFkjMV+QchhkvCfXklzjdXCh
	 2PoSGOZGoOutoBigRjYn0/0gsbTWRdkcLneVyHa3QeD+uTuuENKwBG7DXJukmlG3bV/gU
	 YEWAVbe5kKX9blkSt+yJP1N0UiXzM5zGtLvNSrf9m1mhuAvVjTdjHfYJqPMm5kqCi2GOI
	 JWfmPDSQXWhMXfkcE52lpuxUU60CqqBNNkfvmOh3xUx+6IFpn65AWuj1dAiEW195z2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932322;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:Received:X-Forwarded-Encrypted:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mYT+h+MsSnshLdEmQs1RiF0XrStYzUfB7RxBg5vrXg0=;
	b=vFoWPEAWE49WlJyffNqeI4+3Sb6QJcOC2J5lh8FAhr1nO6iUCzND7kuZUKhDt1jEAtvq
	 yDCZznYjpsk4d+Dyn8jLu2U1Rj4FboQzp608Z7DNnb3OBy5SxL+ZApM3Pta5FwGK6tcs8
	 SIeVh34jyJ1OMiq2WSvZ1gMfoQppVdWdsrwtgL87UtkxSFws3va8IYPAndonhCrQObegi
	 MG1pMADfeu8BQm3pui5JID9pL0QlzuAU/it1VWE/TuDbiDmZJ4Sw8jQipcgHvntGWIcRk
	 Qb/wuPg8OQWLHZlailq61PfC2vWEw10Ejc/OLIPGvNry/kARDADbPMaJCzWN7anNjBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55CB606A33E
	for <soc@lists.linux.dev>; Tue, 22 Dec 2026 09:38:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix)
	id 82E541F000DE; Tue, 22 Dec 2026 09:38:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797932322;
	b=v09v4aU1N8aKIsnPCB6sisr90FJrPjnU/u2idqhJUlEagxziuObYjOP1f5AgFjzREp92
	 roLUcTtxl7OtvdrI+kL79DU4ljp0f/lNAQpiPBBnJXHClXcpIZEyzU/LZ8Y2X0CFfUjbX
	 yhFlb1f5o3RB/xsljuP0tCD5Qwta0m/27dmDpDT8iHwS2xNih3CLdI29krV0FaRnKLLZc
	 iLdMXd+RVfD2UhDFUNk5fpQAeCFHMt1Ymhjj1cMHPY97cMEBSSm2mR/6gqYceRfXcAyWL
	 lsGbz1Yi5mJC1Dz9u3pLEEPSiUyKcCdCMOs4pncC7BMZ3Uz0LARWU86zAJKwlvp+R1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797932322;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=mYT+h+MsSnshLdEmQs1RiF0XrStYzUfB7RxBg5vrXg0=;
	b=nCcOvheme4lrvYWHt2OUHa3Ifl7iEQXzuNQAAbwuaUL+cnSWiSwLowLheefXEL9CRhbm
	 lexDCJ29+XTO4ADuOH2aRb+L/e4uJkztycjMTZOGISSaEjNQka4aWIuV7ZWtB2zOB9IwI
	 wxnZeZ+rYC5ioFlfxKIQMvt8HVWtVRIZZ/A4nJ7HeFMMDzfcJ0LRVZiMZ9UHRzWFYjIy5
	 4Mi7tY93/SzV2cj3NqlscA+lSgQtZd/Pb2zbICxW9K0trtz2btCljlgh6Srmf2TEUCInU
	 xa2RwB0R1R+lUKpn3nJWVOO5ND4opGx30oI+b19cx7UuGvq652UW3YYHDZ6C1QDjIYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 78EAE1F000DB
	for <soc@kernel.org>; Tue, 22 Dec 2026 09:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 78EAE1F000DB
Authentication-Results: smtp.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f0339ec561so190844e0c.3
        for <soc@kernel.org>; Tue, 22 Dec 2026 01:38:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932320; x=1798537120;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mYT+h+MsSnshLdEmQs1RiF0XrStYzUfB7RxBg5vrXg0=;
        b=QgakVxkvwCvfkt1dCYSWvozaKUMBE9tiFAfIZQYWQvHXc/x5LonUsLPajGVsLaWUC2
         KlYk26zZAre6dhAyHB1E1tr4fzHbLtBvd0qHAPL4qgKhIZNu23kQWKWdyfE+yWoR7Mol
         8paSKUc7nC6nWTfGJ/EXlG65KL8xtM7EE13Swh3FfRDd2QacyFFi3lHixF/RoRDD9yby
         VH7D4p8Bb1QLZJCjQpexCh1bQUfHgSbqLll5+URtqmfxVyXfKdQdJZZwMmixbc2vS1g2
         k+L6+qefbeIsaUhqFi4T4k5UhUaEbSUAtVpdKBmyQKGS2auPDxZ4p8tsFb6BktuWhQTp
         ajWQ==
X-Forwarded-Encrypted: i=1; AL+hErFPW1B6R7ffrENEj9uIqHDzuMTJDuq6p1BLFQuxRhYfU8JZEwQPZAEXj3dQ2pXX7HyM8TY=@kernel.org
X-Gm-Message-State: AB4q+uFdh4iQW1n+x7xv0xPqKZJSg4qazkm5exlsl+Xcte0AaXdNaQih
	HdBCvSAsK9ehvcVRDLbem4TpOZca9RHKYG9BMEc7pVl/grKHMfey80PuKpFi6Nhz
X-Gm-Gg: AZFdTZe/Omp3qGycgq51xpgUZVv0T3Q0DOZPSFivGyw2Ma2UPrK0BS0AEHl+KMvMAg8
	HI7jnlxpjIBsp3RKrinBg54SmqcPH4fOTtqTTP5UaY3p3a+arDZbNrEMWDX8hXkp3GM1WzwywDp
	Tetgseeu9p5DdTG1MTMfZn/Hs82fKSrwms4UofqsT8nSAPFzSosLv0KUffYNTaCjb1Q9CIyZfgB
	4wHGNYTOUOV8OJIZe8fZg8iF+IpuFNifkMNBWoJe3D4Jh2hwAkAdC08sqwmJEI4kTleGieDhXRc
	NGXFW0tnAp5/B5pAeESXwtwvDpfdSNurYN0Xe/UY253DC+YYfOx1Bs/5o0SlHn75ShEbiHMGRKo
	hGQIU1LEW2ICYtwf+hmk+NU9KEvcnpiCOK70GTIKLXwnPwT7/U7ulhvmzvkXxUYxnEfnhCBCQRw
	2QahrN+ZwKrCMyTWETSvWv5qOJxUpSblZmG9TGbQq6J8aBe97Vb0ODpmcs3A/zDm0Cb6h4L9qcU
	Dmh0+Jw2mEiKc+SOEFrEnKZBZxMkOm3thv8WIq9NAmWVljZ2np302BETl3UXZzCARSx7+GETiMj
	gj0DO/gfpChO4GwrkV55NyjXlcRo9wKUcxTHRRrgRB1aTmdYvPFVo1ZjO5Rt66ANH4TlblfR/sJ
	GGXLskUuaCgk1
X-Received: by 2002:a05:6122:6855:10b0:5f0:4f22:b3db with SMTP id 71dfb90a1353d-5f1f4b07832mr208615e0c.3.1797932320347;
        Tue, 22 Dec 2026 01:38:40 -0800 (PST)
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com. [209.85.222.54])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d903bcb6sm2766340e0c.13.2026.12.22.01.38.38
        for <soc@kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 01:38:38 -0800 (PST)
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-9a390d301abso129991241.2
        for <soc@kernel.org>; Tue, 22 Dec 2026 01:38:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG1o4KG09g8rBqLZ7dLUuFqLlGw8dx/uutizBj7Fs6QFTicPsjMQfKT1+Krm8XQuX4+8pI=@kernel.org
X-Received: by 2002:a05:6102:3f0c:b0:7cc:a3a4:2a04 with SMTP id
 ada2fe7eead31-7ddbfe5c9f8mr355529137.3.1797932318230; Tue, 22 Dec 2026
 01:38:38 -0800 (PST)
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <axbi8Z2liwL0t9Y9@sirena.org.uk>
In-Reply-To: <axbi8Z2liwL0t9Y9@sirena.org.uk>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 22 Dec 2026 10:38:26 +0100
X-Gmail-Original-Message-ID: <CAMuHMdW=PdC1MvoOLUFueMqYg8Ut23ksaLwO79b7P8C0YhfYRw@mail.gmail.com>
X-Gm-Features: Aa3M54qMMmS8kLuF-ukBXQROSjAtq2Zd3-p0Mq4kEHJTtiVyl_Arzd1S-mQrIW4
Message-ID: <CAMuHMdW=PdC1MvoOLUFueMqYg8Ut23ksaLwO79b7P8C0YhfYRw@mail.gmail.com>
Subject: Re: linux-next: manual merge of the usb tree with the qcom tree
To: Mark Brown <broonie@kernel.org>, arm-soc <soc@kernel.org>
Cc: Greg KH <greg@kroah.com>, Andy Gross <agross@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Elson Serrao <elson.serrao@oss.qualcomm.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	Linux Next Mailing List <linux-next@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Mark, soc,

Thanks for your resolution!

On Mon, 7 Dec 2026 at 17:48, Mark Brown <broonie@kernel.org> wrote:
> Today's linux-next merge of the usb tree got a conflict in:
>
>   Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
>
> between commits:
>
>   931e632655ccd ("dt-bindings: soc: qcom: eud: Add per-path child nodes for UTMI routing")
>   b990e0cc9a29d ("dt-bindings: soc: qcom: eud: add the QCM2290 EUD")

Actually the above two commits conflicted semantically, too, as both
commits added an "allOf:"-section.

> from the qcom tree and commit:
>
>   7db55c8bd5424 ("dt-bindings: soc: qcom: eud: Add per-path child nodes for UTMI routing")
>
> from the usb tree.
>
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

> --- a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
> +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
> @@@ -145,19 -133,6 +145,18 @@@ allOf
>         properties:
>           ports: false
>
> - allOf:
    ^^^^^^
This indeed has to be removed.
The duplicate is still present in the qcom tree and in soc/for-next.

>  +  - if:
>  +      properties:
>  +        compatible:
>  +          contains:
>  +            const: qcom,qcm2290-eud
>  +    then:
>  +      required:
>  +        - qcom,tcsr-reg
>  +    else:
>  +      properties:
>  +        qcom,tcsr-reg: false
>  +
>   additionalProperties: false
>
>   examples:

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
