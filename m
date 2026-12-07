Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623010;
	b=gMwWhGextNdWQ15x+AIxrdlgMpCunVwDoHWGzyjBg9JOVXCTN5N8TE5c6h/27K+/pHMk
	 9I92J3EJqj7ZvyyWJB5DwcihFVbKkBWc3fl6FZIwFq6/LibxRUX+DLcz8b/IfcyZ6qGIo
	 QdA659tv4Cm+0yPbxGz771xwAF/jyyiQavHN5PGxYbveOuubw0gmZkIFnq+kFdjx5U3WX
	 X2M96ASNZqih//6aHP8NFRi17xfXySvp7J5rj+wCfCF7uj/zJCA/nV0RY9XCFPSOfuUUY
	 AJE8NIxfOwtn/vCOHms3ZI2tjvifky6//nyW9qij1XEf/ItVzElWz7Xw1CGeXGslMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JfeoLwq8iLUI/rXNnlXv/IWP/p8L67FMpxcITHJPRHo=;
	b=Zv10jKl7E7Z+GxVPfpeej2mH+NK0axX4lvzg7MZRUo4ZIEAsFQroRUTJYn0absb249mX
	 Hd/P9OF1SB9UTsN7OTSJRPDkFAC5imDQh8tyrgiizHib2UMAVzU/pyRof8ZvAzQ8aOsCZ
	 ky35TSwMZ7nx1kmDWwwm41m1gPd4PujX4MvCgVG9UbMBxfkXtukeQCPPAiBzWhFWqBn/+
	 LjCcLkjEaCf7tyAMATbMABHp96RPwIjKwgMX+okF+tx8v2CbwAUppxnSj02t4QsyWsg9n
	 FUwVsT2IomcmHejMnf8rW8mV0LAy40Ew3/tJqtOFl7qKTsNziR/pwObIYhd3ICUvsMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=djk1UNXG;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA32F606A31F
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 05:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA32F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=djk1UNXG
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b59dfe466bso3573693c88.1
        for <soc@lists.linux.dev>; Sun, 06 Dec 2026 21:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796623009; x=1797227809; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JfeoLwq8iLUI/rXNnlXv/IWP/p8L67FMpxcITHJPRHo=;
        b=djk1UNXGnJraUaj9IKac6105Z9KIKxV0CMOPYa9pVGWY4Ku9J+oxiim9hvO7iHRBGD
         gXft0L4RDE/cFP+De3aNhEHsuXcNeBnbNdnY6++tF6XLbwfMFTnttya+HywQ04hriuNz
         aRx8eCHojgLakb30c7zXUROWgbOpcKsErLwstnE6zIhhf3M4W3Y4fblxa1NoHABU3Vw3
         garEaxlmvpMVDtdqpFkAOj2Fh2BfuTRBwDXxgEXDCaG0VXUwmZfihzmCQPeRZHLzWx1L
         3t7p9+lGEJGZnHSndT/p4S+GBNlYGXr5ASnWQ3eHGkSIpeQf5/mxbybCd6FMMosyaH4z
         dx7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623009; x=1797227809;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JfeoLwq8iLUI/rXNnlXv/IWP/p8L67FMpxcITHJPRHo=;
        b=axoUXbxrmu2lwuWTh/ZcGQ78IweVgSnnhIASFdnSnM2Y9w61lN0UBZsw4LgwG49STo
         sq6U8JgZbmuMK7Yb6X2fntQs+A8omZz7V+WM/cokkuNYWtQ5qJso3//NwKsKGtLyl4jW
         9z0aGwWuIX8O5Z9rFKJXC0Q4A8tTozHgwdh176pVeRwXWEAUzLMWM5/G4N2xdL8f8DbO
         zNkSu0020QeThSiVvcWJPBUNA6byHBevcYGuCuFjDPtQDhPVAaXpNBrKQmolGzfP+z6u
         1Ak/hsow69EX3xsSQ3GEt5sVPMNF9opjHLOu1+B6E8VU3GRjTsuLjFcwKSV5URCNPa54
         fkWw==
X-Forwarded-Encrypted: i=1; AL+hErF8+uDJ4lyvYtNPCvMsrA2Q5hrqJP8A+WVEwmxEvXXHKYnPtz+ygwXz9bJ9TEgUo0Dv2jc=@lists.linux.dev
X-Gm-Message-State: APuU4Z/HrfnNwEVHZU49A15jqYROx7AfbATbK0KpvbpAWFYPOJZYBjHS
	NfDfnaJfm2V3HTi4GPApHUUJpXIOu1mIxzjfn5FufS4sw4y8IpvyibQ0+cLyZ+3gN4g=
X-Gm-Gg: AZFdTZf6GbnHaS2YJEkn5TG7ms1vhexqVkAZiVjgaYptlamCwR7AzqToVwW3OB8AaO2
	7aCaD6yiOVyB49FgO3kGR/af4YX24T4q7Fo7fRCH5lK5IvaIMwo/tjHrSj5tUYZxuECbQ+IyF0w
	Y8HnxrUJedK7NfT4ZQ7mVIXL8rx07/E3CqwqjPEhiFGLC0oDCkHa/WILre5GViNAxEfTkeKe2L2
	hzw6jwsuPZdmm+EAxTlHHgDEpmUfLUF7vD9coSTGAD4RtJDFHBc4UE/zvMEGRIK+EuNcjlwaEhg
	PMpNJVuZCNyuuPxSoHQHkbmt98VjDmj+ZmexlK8tAJzUS8vCFrcznDZ35ggJdM9p6v3e8CazfIF
	j3jdbtTZk/vhwxGIkEOhh1NU5zEleJkdNCSMPqicMYrbArrZDPLfS4EMcwvIsIOxK7eWxDq4zfY
	XPJz4TENa6eweDG+3QgPg9r/DGBRlWbFL33R7GmzlSSr64hXMe6ZA74SH/XbvqH2+AtQ4vNFnbb
	R/3wEKTvP9d8JbKWDmrEB6gRPLqiL1D2QAx2MeuQXiNvasaW+6N0WJhlevPrYQUvDQGv4GJS2dR
	eQediSUf4HBPjb+L4JP1pQXf1k17
X-Received: by 2002:a05:701b:2704:b0:185:b157:f271 with SMTP id a92af1059eb24-1b5d70f698dmr8850843c88.23.1796623008366;
        Sun, 06 Dec 2026 21:56:48 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm31701272c88.13.2026.12.06.21.56.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:56:47 -0800 (PST)
Date: Mon, 7 Dec 2026 11:26:45 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev,
	linux-gpio@vger.kernel.org, Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH] pinctrl: spear: replace GPLv2 license headers with
 SPDX-License-Identifier
Message-ID: <axZKnccvZVpDKFZ_@vireshk-B250M-D3H>
References: <20261206214649.216303-1-enelsonmoore@gmail.com>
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
In-Reply-To: <20261206214649.216303-1-enelsonmoore@gmail.com>

On 06-12-26, 13:46, Ethan Nelson-Moore wrote:
> Many files in drivers/pinctrl/spear contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments.
> 
> These changes were largely scripted.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>  drivers/pinctrl/spear/pinctrl-plgpio.c    | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear.c     | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear.h     | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear1310.c | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear1340.c | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear300.c  | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear310.c  | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear320.c  | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear3xx.c  | 5 +----
>  drivers/pinctrl/spear/pinctrl-spear3xx.h  | 5 +----
>  10 files changed, 10 insertions(+), 40 deletions(-)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
