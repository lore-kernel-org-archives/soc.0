Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195285;
	b=uJmnxnWkD6GAGk5RTv89X3LQqNaFybL2hP5nA/y1yPJx3rG5gh42JdDt8QFQlBmqujPK
	 hG0VV7J4+yDUgA6RMTpba1SWJ4GEZdxXGyK3XhjTaf+SU38ZYX4UnqHNbVRgG4nNPzWHu
	 XqoUeujrXIFmCG80HH59tcN3SGPaLzus/7zSEIahDBeXwtfvfAt8aYwL+fJI/UhcIXUps
	 d3DXh9LoIAXWUeotTwF2PlB4/KDXcG/9DF27+28p6YD2pFNPubHKUlB2vJU8ukpSAgoRJ
	 wc9uee8Njx7j3jYe7xn1ZOsC6cVUYylgPCl2rhxDmnJbv8o3V3gvTK8mklgmNPzVJ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9vM9mKLSUrYAJKt9WhQBH7RnUOPSMuuzLzJ1fZIHnjQ=;
	b=rKJImjx+3QGA86zIPk4aOmdpHtoG+UGu8bp52mLwEkvkHWiYmtQpy0p8PyQq8m1xbEo7
	 hiwrTNcZMv/7mO9RYOsMzwnKQ0t7ZuNYvdF6AZdqZravr4ljLlnMkpYj85yQh081q3FIC
	 IZrmiot1NhPue9gogIZaHaOpDEuFtwLfOAPJ7KLeumajsfU/wKmBtptEbW2tLSy01oCrh
	 LHhnrOh+7f7kAOWNWzkh+1LLHLj51kmKTGt635RaFL7d6AIOTBewAzq0rymRSAuuCeEfl
	 rZDI00m//A59nd60Tq2FtAA5gzGUK3wJm4MUKU/gk4WVzBLEnY5nIHfMhQrcA5PrYYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aI9huvoS;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 934A6606A31A
	for <soc@lists.linux.dev>; Wed,  2 Dec 2026 07:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 934A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aI9huvoS
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso2688562c88.0
        for <soc@lists.linux.dev>; Tue, 01 Dec 2026 23:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796195284; x=1796800084; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9vM9mKLSUrYAJKt9WhQBH7RnUOPSMuuzLzJ1fZIHnjQ=;
        b=aI9huvoSLRITD/iBQB7morFXtdjgzrnuLRBiHgnR13B1IYdddC9JgJ9rG/gbRYK26O
         Ltb3Egvqc01Yh74NMWTi00wMIR7lNYy6yznghpwckMlHVF3Ensueogd802wwE8UpUKwe
         zNGFTN/aX22en8LrjorivV3Frw59UwuZjShShy3HNyXDrFkGEeBHWa4nwgqd3oqu3qdF
         cTGd+2nYBk0K6T7WXcjbubrj98P6NsITXLcJDqGpSnsFNlyDZG/kayc0loAW4Fj3KxOV
         Fwq1ee3QyWQyCNMVd8TrDjDPvnTU3c8jeiZ6DL83tCs8czDFWCf/28LN2cEJGFtmSYYv
         UcJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195284; x=1796800084;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9vM9mKLSUrYAJKt9WhQBH7RnUOPSMuuzLzJ1fZIHnjQ=;
        b=b9wnKcd8s1n/2H/wV1pPps136907BnFZhDF93f05vqjpE19jvRUTnVYfD53lPez1Mi
         2sEsgP6e2jhI5KxqXi8Ne0nOEyZkmaE8yTzlYpqNotwvIFI7hwmceFKC8K40N49Ed5h3
         HbtBP4iymO1eE0eobckbQ7ktixpLzSHXrPI6+W6wGrzHKoMtEFWE2goOvEdr6hUHfweB
         7L4AGx58PNjboIqxKSvGEwE+O3u5QlEE8gre3WOLccATEg9CsEGU/dsTmLMfKPXQumTQ
         gk1UpQ7yibLrcRjFqcCJiWLJPzR7eVLNqQEk4JSrmDo1Ds2Or78yFyljcUifHlzX+Fkm
         ZhEA==
X-Forwarded-Encrypted: i=1; AL+hErFiy1mn9oQARxSmEvRIEOF8moJ/MxZdjp+2DopMFVFkuBGS2a5CX/TKJSi1+4seMWP5s/8=@lists.linux.dev
X-Gm-Message-State: APuU4Z8OOjVMCkD/A8BuMqJ/7aXYAfH76GDu35Fn1DRJ84YjYl6b5G1s
	PmOamMXo0Ls2U5SM0k5Tyv2IBCZOujMfVlPN/snhljBIWRP6Qr+Zv8CuMGIQj2zPNKE=
X-Gm-Gg: AZFdTZfBY84HCc2hIqyl2zbQ6XArfXY6FD4+1OnwHzxgc/O3Y6ZFbeMS9WiVhhcWwGC
	rVZFdwvkv74KZeD17HdNszU1FDIlQKKJn20vZGeZIy7+Drjzk2a2x8NS3J/RsVFhOLXv+50khuZ
	cvEsg6lVxOxwop5PB/EN+GpSQ4ZTz6O3WyDcecaFU6K8J/0KUSqRQYNz4+j/oovcwqiGdVi8AYM
	SE442F+/Ky23FhQpDVoXnZ+vGqOIHWwi5MIL9U0XCMFp/3bmp0jXO/Ny8tjU32n/cIdwVPdf//p
	I97vqsKerpW1jfHMIhUpCIC4uyerYBU5NrR64HgI1InDI9W2j3wtaqJLadMuxF8Fw4NDSznWXyI
	wEv5x3GD+VIb9YZ5E+aBU+CNP40BQzNMGEcNPOt29rge4pZ9SFSJX54i0RisT+t9mjZlDNSvC2H
	tsSf84hzVfhKUhwcbSr53WrS0BWmsgOuLieF7Wr/FBFOiKaU9ez7eTOEE8vOlBcl9joKqYRnT6l
	D9+BIDCy6jGiUFAPcqVxSZNBwCmt3EDV824Ms2YY2UvpMlv+Pw6DMA/ji82Is9RkSK4Y4TyuFn8
	R8WBSnX/GAlEkDQsFaS9n2Li3tNxZM9ygkMJz16pqirnfMU3lQ==
X-Received: by 2002:a05:701b:240b:b0:1b5:c45e:5e70 with SMTP id a92af1059eb24-1b5c45e5e75mr1846294c88.22.1796195283313;
        Tue, 01 Dec 2026 23:08:03 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm100850161c88.13.2026.12.01.23.08.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:08:02 -0800 (PST)
Date: Wed, 2 Dec 2026 12:37:59 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vireshk@kernel.org, linusw@kernel.org,
	linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH] pinctrl: spear: plgpio: Unprepare the clock on probe
 failure
Message-ID: <aw_Dzwm11Pd-7uwY@vireshk-B250M-D3H>
References: <20261201132243.3299893-1-202300460064@mail.sdu.edu.cn>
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
In-Reply-To: <20261201132243.3299893-1-202300460064@mail.sdu.edu.cn>

On 01-12-26, 21:22, Tian Xuechen wrote:
> plgpio_probe() prepares the clock before allocating the parent IRQ
> array. If the allocation fails, probe returns -ENOMEM without undoing
> a successful clk_prepare().
> 
> Set ret to -ENOMEM and use the existing unprepare_clk path so that
> the clock preparation is balanced and the allocation error is
> returned.
> 
> Fixes: face7c04b030 ("pinctrl: spear/plgpio: Pass irqchip when adding gpiochip")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
