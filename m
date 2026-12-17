Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482103;
	b=xHcSR7uiMRy2QBWCy4L+V3gYdyKKcR3ohNK4SLXzdtHp0judhsf+RU7gmaldrZdsEQDK
	 7cX74BDMl1CW6U9jVCecxtc0VGZnPLN2T9ALfBhvt87DSNhS1FORHkV95B9J2vN7I8ONI
	 9/nd7PJtJDJUi6ZDGYF3pyP0Fe1/JFOWs1LkvQyXVOBff6wVvBIUFtcWHGs3sIEvyc+iX
	 VZPB4UF78Oz0YOoeeOK1KIJ1bxUw1OoxDCZa3QnvS9ij3sDxVWeS6Q+ztpkbpMCah/q1r
	 ZdxEBwxy6974r9zQ1PkzRJ4nK4dXJ1z40bf4+3hKOBN4gQizN021KxM++0SvfYAMmKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RYfHptIyDwS0ahGpdN/vts51ATsiQG66kmT28k2En2k=;
	b=GsXGTS/ZFlamFAlGljDinXJswFtfCGuRTacp3n0fSpqWfAEx4IBZP0d3dqIt0mVasoWs
	 mG6xUeqIgY/phmk5mpLsLUYOwpb7T2siNFoYciFoWij4YBXX5QQTQF6hBLRpoC7aufD0P
	 0CGXynVDAt+XNViCEoYNl9PFUcltM3IB8sKkX47gZQa4rKfry7hAmOImGeUR7IwcsV36q
	 iEQ+ICRQCRX2F+gBMnBkl0uquLsihSwkiYPznZ20+zXrMh7AmcBJHgYStQnT4iyq4UiWb
	 rbPWZR4ZEp11QKwD3VFysTb3Hn/eNuvFPvXrf84UGUE57jwwPgaAAtoiOs/Ltru2DMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="t/yxhGXd";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A508A606A320
	for <soc@lists.linux.dev>; Thu, 17 Dec 2026 04:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A508A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t/yxhGXd
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so289567a12.3
        for <soc@lists.linux.dev>; Wed, 16 Dec 2026 20:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797482102; x=1798086902; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RYfHptIyDwS0ahGpdN/vts51ATsiQG66kmT28k2En2k=;
        b=t/yxhGXd7M2Cp2kb47Hpk/hzh8vKC8pQqneROP0cPn/h+IOXj1z54Vmxqx1RnIthRW
         6zsEAi0zbJNAmMy9pd2Tle2weldAL4EbE8fB7tGWjBKVt5KP2trsZaEyf83jfluueGJH
         e/tJovwsC4PPWNElDmSZmjYxB7ml37CrZbObxL8CyCpQDv/Go4TPJ/PNCR5ezIsFVArj
         9dIdxAoL5DdPSNTgdZclUkjKHFfe6DdmEx99oDnVMbTIwlNzzNbjQRwvbcPkb+ia9SLd
         0OYvxvqZPCMAP7WK+eJYOpKpGQnLqTB+95nHBBgie85RdKD63l1PL/60raVtLwfTGHbA
         9Dnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482102; x=1798086902;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RYfHptIyDwS0ahGpdN/vts51ATsiQG66kmT28k2En2k=;
        b=jBVRJ5gDh2CdF6i05cmpcumFitjjaQctoFaHc2eP9wMAtGfyHzawZjZK5QVoFSX5Tr
         l5EqU2JMttAPUh68QcpJK6wT4LLpxzXYzdLLzehsw21JrmXT4YqVvrPeGNDbiFq/0MJT
         sAAza5njT0BsbN3BQkWyUWqNWMJ7xR1TlvjxsJ/QrFWHZmEaFc0M4mpcu3OcsR7MZhjG
         ruMI+KK54LTM0BI0avh1wnr/jzUa1WQUQ7LQqaCdS8u4/78kt1HFJ8drDNk+Ev03kMU3
         FUKsIc/2SeiOh9bTDRjlMegTuBklcFh1kS4xjAL3EO1rc+OcUuZrTElxYrLg+PxJmDPX
         4vjw==
X-Forwarded-Encrypted: i=1; AL+hErFBgw/IT34nrbuxEPbtPzEpdTUIN52rrwkD2CY2iCXktI3scXFEa36vl7U7hf04FKbE6DE=@lists.linux.dev
X-Gm-Message-State: AB4q+uHrqLxI8MYorBSsrgvMpaWsvmhz2DeisV/ig6HF6Xlqe+HvPJ49
	EiBMaCzyMadtFkrdJJObLiKsfBasaE90FqcZ3CTlYYfRZZE7axffslToWwo0uagAHG0=
X-Gm-Gg: AZFdTZe3+GMrzy7FBxWOOnkRJz/yMZSCyAdHx4C+1LFnUQo7iv+e+hs26z6pScrG9yN
	EO8kJLn1nbctHI0KTP25KEn5mw5uXTN06oJA8Gkd7TttsMu82923VUOMqu4c6NeDwTl5RxXsCIh
	/d+hNQS+O3uTEHwpwj2IRSZ/QE62INQEcFacr2JjG6hlK8JK0+jyjEiEVD0hRtbwxa3BqwLqeTE
	hU05F2CqZNmbnVfUkaJBw/YoVFyVMCIxzxC6i1hNqEqL4QZWLuFltyyQTE0hFDgltQX6Pw4DdpW
	K8Yd1yUfaBtWBseLldvNRSNTKbg+m75F8mK1zFKbOdGP4C7BMgsDKV6kthMo4Pl3gV+UIUqkFV/
	/3dJZa2bKAVvB7XdQ8unLxWESSo2qAG2k7kyhmYGZiZyvG2PTDtvl3FzTdE/6z8+QYcaop71onb
	/1nXhUhGt484lN7UGhquE8T/LAm0o6ZbrZ5XghI2VqTmFETPK9K6Egx9nG01Uotew5l4LXmQLDI
	W3fKjaoYbv4tlIehPRiAfSHp3Ag5DdQ7GU258qZtH87/HusUkEn0oSq/7mA1o1AZzltSOY9pRTj
	YwRxlY5dKHBHpBE3FuG6vsUqP/xB0CncMUnegbUy+UPuXazfNMU=
X-Received: by 2002:a05:6a20:2d2c:b0:3fa:cfec:228a with SMTP id adf61e73a8af0-429e97ae2camr708532637.38.1797482101713;
        Wed, 16 Dec 2026 20:35:01 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d66eabsm2920858a12.15.2026.12.16.20.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:35:01 -0800 (PST)
Date: Thu, 17 Dec 2026 10:04:58 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Minwoo Choi <binast.c@proton.me>
Cc: Viresh Kumar <vireshk@kernel.org>, Linus Walleij <linusw@kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"soc@lists.linux.dev" <soc@lists.linux.dev>,
	"linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>
Subject: Re: [PATCH] pinctrl: spear: Unprepare PLGPIO clock on IRQ allocation
 failure
Message-ID: <ayNmcoHRRT7szD-2@vireshk-B250M-D3H>
References: <a4Bb3WfUsCMfqR0P7elZci3TMEvFeeFPUo5xFha2LM4b_MiL3aNqQSl7ukf4wxUQEpS3l6mjNJYTKhcarvasRfLai_jBwTZ3rwyPgnrW55c=@proton.me>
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
In-Reply-To: <a4Bb3WfUsCMfqR0P7elZci3TMEvFeeFPUo5xFha2LM4b_MiL3aNqQSl7ukf4wxUQEpS3l6mjNJYTKhcarvasRfLai_jBwTZ3rwyPgnrW55c=@proton.me>

On 16-12-26, 13:50, Minwoo Choi wrote:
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
> Fixes: face7c04b030 ("pinctrl: spear/plgpio: Pass irqchip when adding gpiochip")
> 
> Signed-off-by: Minwoo Choi <binast.c@proton.me>
> ---
>  drivers/pinctrl/spear/pinctrl-plgpio.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
