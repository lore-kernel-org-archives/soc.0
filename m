Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028169;
	b=Bnbf3bDN9bNwOgAl2go60sk6aMyv5umsSeOsLZKYNQczkD/7eiBZFQSKxXAxTynBZcaI
	 IiPU+gEK+b8mW2iLRKAOKMM1hpfpHarqYzQFPa4SBC/1e06enhHOhe8Stfnr/8AZ+lZxy
	 rKDJGFbZHELwIefNXL/sxU+9yXCyHeabjCUaAZseJlrBUIC4m0ElWXc9c1nR1iR4zjx6w
	 pRthA1g5bd8Oq+5e0sYSSyB15BVSVoom8CngCkiYTQVM146FklqyjoMOH04Nr9+nvMLxD
	 UbHooHZ/1aXibdBsyDF8HJVYN3CJA7mtkx7hcoTa5HetcBjZjGmZA1Uj9ITnrrqGENg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LSG9m7UqknGfnbjcl8XfP5wXFcLWQlRzpWMcPTwv6zc=;
	b=1FUXKnIgOkP2OMi41orFCHAXYim0osiOMNqHpQ//P/Q4Qk/1s1guzN+WGdFGCpOEIOAv
	 Ns3Bx1hsvGpmd/e+QL2wrH4gUmAR6D3qmRI3CZk9hsfA2aU3xJKKgcwLEeoSwKOoEECZO
	 ji3vlNH/0keiQHBc5AqZtilbadrfNU/A6Hs3N3OCMhWAbExz8mpj5AMayuGx8nJ11Ki+7
	 tG9OtUWzdSBYZTDFmR7834rsuziwyQo4DYf5n+g/yfpPIY35ZI3mFPwxo7Ld4oVbKAz6b
	 mTcqbWDTQck3GsYYFEbH2jhGLwhGburT9+qzwBi2YqNK9B3tcfy5Bqozkmh0oPiIEdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w1aSq9a8;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA488606A693
	for <soc@lists.linux.dev>; Mon, 30 Nov 2026 08:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA488606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w1aSq9a8
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386ab9ab619so15052426eec.1
        for <soc@lists.linux.dev>; Mon, 30 Nov 2026 00:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796028167; x=1796632967; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LSG9m7UqknGfnbjcl8XfP5wXFcLWQlRzpWMcPTwv6zc=;
        b=w1aSq9a8AFxqeItXMKBE2yrtec9ow0ftDJnzYAAUXXBtJX2H9JImaZamr2g9yQdGPe
         gnfR840EngNy4m0tmsRTxvPmFeCHWxlYrctlqphexYfm8qZLyFLVGZf2WYUxeDlm3oiL
         ti2OcH9VwvmJsTfzuFiCU6nzCyjlW8+rlyqdUy27VQ6ySJAr8UhXgIpHGB3mopz2kL12
         YPwW14sBCV6z0pFwrvj7DwnRgZGzX1vbvZ53uDMaGZPo4BEA0jim73t9+E/LlR4xrmYF
         omahfJqrzJ+tiWf5WSANV/ifvKhU70eF705hEO+Mv1h/t+T7JOKAdg3j5+A5JI43vvua
         fmWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028167; x=1796632967;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LSG9m7UqknGfnbjcl8XfP5wXFcLWQlRzpWMcPTwv6zc=;
        b=ECesIA0Ej8w5LlefYJhOLcArkVWUvniCz20NO+f/k1cnCdfa97OIn+8sYjvr1IA/jW
         kFznWUaBmK1LGGOrw/v4NQSTy4pjWVnbEIWz+6ZtqGOpK4q9vFGWVEV5OJcnJeGnye9b
         POPcx5o7LDTyMA/dQdDz57MihFBmdNfXdHVcP/XbkvI+Hv+dmZEENpAOb98u6Pm24xDs
         Xyn5+2wQ/JZ1SmB4jmc9tc85iWt9nVDOHpwnh0cY/k5Nki5T7qFE0Cy3mTA3qg9EqclW
         /VpSRBwE0990NHIWzse7QlD4pTU6pwd4U48LCrwHTMLn9/wNJXDcx9zxptrbq7V0aIXB
         jHDA==
X-Forwarded-Encrypted: i=1; AL+hErE5tdYxM4TEBzuHms9sYHGX6ZIWab9kH1d20kbrghlHiZUgAyBCXnFVEbwQT/r7wImm0Kc=@lists.linux.dev
X-Gm-Message-State: APuU4Z/2y3M4vj1DpQrWG4nHry34PEmKyS76S1MVwSDWCujfUTOkXJDG
	xhHlwrkPdihb7F/nmHmdJ2BqS4r6IN0dREAeaj0RZbgJoYGKwqXMLFs/pvB3nfvP/pU=
X-Gm-Gg: AZFdTZdFaniu5FFmSa+DGE5Ta87YFT1UH/qNZ8XNfTjSTcxy6gUYzHSOy74x63ptGdQ
	ilXTBAWuMBWOVLbcH0zVUpdQHQuLxm+FtcDyu4i4PQ3Amh3Q8AMZrrOehD5gN+6QwB/CVlpBrPi
	MLwP2m/18x/2qDZ/VJoQV8IsgYlG7b9KCGJyxI6Qp3X94NtICkTxBXxIYgldK18Bprx6PaXvutN
	D+yCNBRd1abwGhVB5I0BlzWRercMUhlrqhX9pMAFQTFCjcxmkUCcaMRkDaQvrf0L5FZUGdNe5b4
	bIxoP3DVf6XrFGSsT/1bRO9BEZ5OnM+jzI++IICscQYbmyu3QgxFJVw0QNf5BA2q82sdjDOCbyZ
	eYiA4i9n2//KoN8jvO64s4q5CumdG1zl2JiPePrxyCEz6tE2boGpYGJ8200QpHUjoEDbOsqRc+M
	sKZnRM+F5pnrcIv45+b3A8JZBS8pUMSShPUQNDusrZeniFLZkJF50Xk22F9ub1Orvr65S80ae8f
	CjjUutE7xIc4GnfzmGbwrBBYMvt3IiVhkrDelbDOXN3Wwn1f06LfTcz/p0qsozhDnkklAgMqchE
	GtKW9Duobl0S4fMRdnhfcx5SrpyRA/IpK8nze8EH04L5tEAMfMs=
X-Received: by 2002:a05:7300:dd02:b0:386:9957:750e with SMTP id 5a478bee46e88-386995777d2mr27871011eec.27.1796028166760;
        Mon, 30 Nov 2026 00:42:46 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm13600990eec.22.2026.11.30.00.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:42:45 -0800 (PST)
Date: Mon, 30 Nov 2026 14:12:43 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vireshk@kernel.org, linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev,
	linux-gpio@vger.kernel.org, liguangshuo@mail.sdu.edu.cn
Subject: Re: [PATCH] pinctrl: spear: plgpio: Unregister the GPIO chip on
 removal
Message-ID: <aw03A1WWQLtpFwuz@vireshk-B250M-D3H>
References: <20261128110232.875407-1-202300460064@mail.sdu.edu.cn>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128110232.875407-1-202300460064@mail.sdu.edu.cn>

On 28-11-26, 19:02, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> Device removal frees the PLGPIO state while its embedded GPIO chip
> remains registered. Use managed registration so gpiolib drops the
> chip first.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 604bb7da7780 ("pinctrl: SPEAr: Add plgpio driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---
>  drivers/pinctrl/spear/pinctrl-plgpio.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/pinctrl/spear/pinctrl-plgpio.c b/drivers/pinctrl/spear/pinctrl-plgpio.c
> index b5fc76e114be..b17df26c82b1 100644
> --- a/drivers/pinctrl/spear/pinctrl-plgpio.c
> +++ b/drivers/pinctrl/spear/pinctrl-plgpio.c
> @@ -612,7 +612,7 @@ static int plgpio_probe(struct platform_device *pdev)
>  		dev_info(&pdev->dev, "PLGPIO registering without IRQs\n");
>  	}
>  
> -	ret = gpiochip_add_data(&plgpio->chip, plgpio);
> +	ret = devm_gpiochip_add_data(&pdev->dev, &plgpio->chip, plgpio);
>  	if (ret) {
>  		dev_err(&pdev->dev, "unable to add gpio chip\n");
>  		goto unprepare_clk;

This driver doesn't have a remove path at all and can't be built as a module and
so didn't use the devm_ variant.

-- 
viresh
