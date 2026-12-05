Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796514537;
	b=tXqXmXdCyVUvWXnmBF20iO6dzw9Bd+5r0Nb34P7yaj48hS/CJfG0jm4jYaXf1jfRHBNl
	 r1KqVmVZDgmgW58MWImO+YCN5tx43SdLBl+BOpH4rhvap1qruC8gMWQrzcpG6Lax10Tju
	 EAgDiBSTh7GAgD/J8nLthIupfvDLESipP/dcraGFKPglolwv79hLfzi6sI/as9s4XFtKL
	 02Znvy3mVp22aNh1LZksnzMIehhd65+qwlkMR0QxeXezu5Ir0lU4A7v3LrlA8NOj4uvoS
	 mKXDgdTXU/tSJyGahlaGEzGo0PFwdnHZGLqz3XQjGtgXyM0wKS8vP61KEXCg3X2L8mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796514537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=AjMfjWLx/nhypBsfa3TBtWfPvmOs7bWJdJfSFcAcWDY=;
	b=g+/gcr7zPFjA/HiLzBuQrcBtKFtTA79xI9JeosBWLGuqLFnk+AgW4UmJ9jEzoWfSk01e
	 G5txEWdFcNcfp0mIEEnbzXnlBYgyoFgq8tAmUxcObGjnOpZVvhztxQy+5BPfeyPzd0fke
	 jEhbzN4th3LPm0o4Qoqws5IpZMPqEATkH0UJynnGW6vNH3jFvi1zKPZfVuGvUnFussZde
	 cZuHX425Pcqv4zTuftY6R1feBtgydL0qV+GxuwGa31MFEyXgAHo9pSeCbluSZc/LF3Vj9
	 4ATGZmTLPXL2+JyOGxuEsZWb+yjCzn6KKABrzgOMAE3grYrn+t54eDBzP5ZAcXk2lXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OIbB2knj;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50079606A322
	for <soc@lists.linux.dev>; Sat,  5 Dec 2026 23:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50079606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OIbB2knj
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-387006852f6so70764eec.0
        for <soc@lists.linux.dev>; Sat, 05 Dec 2026 15:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796514536; x=1797119336; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AjMfjWLx/nhypBsfa3TBtWfPvmOs7bWJdJfSFcAcWDY=;
        b=OIbB2knjopeeGtKXS6UmSS6p7Ebd+kIovOdRmUNRMa2YZ+vtRo1MdjFJAEi9I2Dzlb
         x4I1kQJ8ND74G2kehUrQCHGVY5BbmuHKvXcJluazepAWOe1YvJmKRnZFB77iyUYSP4Fr
         kkrbJdrDDHAWxnM1GqLsiTL6HOCuxYq3NOwwGVw+/Qv3AfUQNLJQ2kmWe0Jzym6pYin1
         l/ra6a4C+c7G3JOF+CITsdJwQvL1u9J1xPdqvQ8vabmGzj8Xriu7Gj+yZ8Bv5hN99A/J
         0c+6kXo76i49lN23mO55TmT0S6/uMBlmXz2iLMfFDU65Z7ry7Jc2zCrsSt7WFGW4mkpv
         RvYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796514536; x=1797119336;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AjMfjWLx/nhypBsfa3TBtWfPvmOs7bWJdJfSFcAcWDY=;
        b=LxzIyJdzTy75/44FGP1v7Kem2xfpIo7Orld267j6kTYx7z9ir4OLJNzxWyqPA4JLcJ
         qyLjX4PG33p+AwanDeD6hUzIiJeHGWaq1b/2q64fhfV3sui3nXNQq7pC44ZVReemJhMB
         QJqZqMa/RD21khZPOItshzZZATIAYVdcZ9qWgTYAi+Ndw4oM9p+nBsKWbBH3unnVFRSw
         l5ch4WLz6L2HxmEdIviYAUXzQGxRnxQk/j4M7pm1oy6RPoZbIj6dZkccyOBV1SnzqmCv
         VOkYFeV1wN1kKb6gx6pqX4NYVf1Qhe9VbgaWG8/qKgQ9cMg5zBRwe2CK29oVIp3yLNT9
         goeQ==
X-Forwarded-Encrypted: i=1; AL+hErGNfia3KazaBw/8np6VCROV0YltF8jpHlT0fU7HmMvyzeuyfc5f169HNQakErOaQBigTz8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGqMbBeTawSkAlUBdA0FRWVoeampUteJohanGHc29Yw/dg5yT/l
	D3Ol1c0K0HD2F1QBKiBRSNeWQudksz8Ns9n80R8nYYiAzVuvESug/umf
X-Gm-Gg: AZFdTZdCQJj1qR4B4PLd+4U6ov+xYdXqvA+iGXk8wSGQv3x3Z80qMoUz2vcNtEn/ylN
	ViFS4zMfv0F9RlEupwmz5la60Alx1VsnqBtt/3kfm5EahmvMJUNnClOHY3pGK0PvyxuA5lBrWfH
	g65UC9OJ3KZOeyH2Bf76LaJ/p6+sZl9/DRUxaML1SOGXePruG5wRCpZfG7KuOic7pA8uy6j5y+D
	ifBHOktQzk6tOInhcyLafxPDveYBpSCvRC1QtmtX3G7XFZOhljKHFRfM9FgHGp/h1uxX+t0/B63
	nLnJoRTzghhIXaq7pbZP/U30uoeodLy0QORVnYzSEK/Gx88acj8tEtDTBwDPWONkQerVVLeC5Xe
	wsUOtk2dMxufTbNs8KA6IRzEdo4HUncaOkJ/5TJYZ0o9ikiI9lGEVvMinXOGiYhsNWliDjkMYQQ
	lz9aVfgBNpz1AESNuOIx2/j4rDahPHIMKi6yt1Kb6LPGI2JpQSCCOx35ncnbLpjmi9zQqCPRiKe
	oIV7IHWEoEpBKZAsDFvHLBH7YqfqqxsJ+EbcMFIuPsv6saknPmRS6OpL0+21VAV02Btc8OnqIQL
	qsM0J1EO2XZmV3prHk/TgfiLN8LWq9ElpGc/pfPe7ob5phdiZO1VjiUCe8K+tDKsUMLEnVTgnsF
	Sv7pcHT/3J9eKcdjD43BBiO+bNFYldGy5bM6ZYMPDjxdA/Fk8gedCFxNEE4mAMWA9jmA553/vIc
	WgIlNJiG6bz1bIjmFaaP03Pge2g+Lg1Cw=
X-Received: by 2002:a05:693c:811a:b0:381:5fe2:a079 with SMTP id 5a478bee46e88-38751fc26femr6339556eec.1.1796514536301;
        Sat, 05 Dec 2026 15:48:56 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm23776402eec.27.2026.12.05.15.48.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 15:48:56 -0800 (PST)
Message-ID: <6e65b544-ac64-42b4-a204-8bb2ea0008a7@gmail.com>
Date: Sat, 5 Dec 2026 15:48:54 -0800
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [GIT PULL] soc: deprecated platform removal for 7.5
To: Arnd Bergmann <arnd@arndb.de>, soc@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Russell King <rmk+kernel@armlinux.org.uk>, Vladimir Zapolskiy
 <vz@mleia.com>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
 Andrew Lunn <andrew@lunn.ch>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Frank Li
 <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Daniel Mack <daniel@zonque.org>, Haojian Zhuang <haojian.zhuang@gmail.com>,
 Robert Jarzmik <robert.jarzmik@free.fr>
References: <7d052ff3-6d0a-47ff-a1cb-b7864ad2c248@app.fastmail.com>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <7d052ff3-6d0a-47ff-a1cb-b7864ad2c248@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi, Arnd,

On 11/12/26 07:47, Arnd Bergmann wrote:
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:
> 
>    Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
> 
> are available in the Git repository at:
> 
>    https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/board-remove-for-7.5
> 
> for you to fetch changes up to 273a6e23f66433952300d1810b5274786e7e4a25:
> 
>    ARM: at91: remove samv7 support (2026-11-10 22:18:44 +0100)
> 
> ----------------------------------------------------------------
> soc: deprecated platform removal for 7.5
> 
> In the 7.3 kernel, I marked a number of platforms and features as
> deprecated, with the plan to keep these around for the LTS kernel.
> I originally submitted this for 7.4, but then retracted this because
> it was unclear whether that would be the LTS kernel.
> 
> Cleaning out the deprecated platform code has turned into a larger effort
> than I expected, currently standing at 300 patches, with a lot of them
> still in need of being split up into smaller ones, see [2] for a current
> snapshot.
> 
> The first series here removes just the bits in arch/arm/mach-*/, plus
> the portions that directly depend on the removed Kconfig symbols where
> these are trivial to remove.
> 
> The parts that are not included are those that remove architectural
> features and device drivers that become unused after this series.
> The RiscPC platform that was marked as deprecated is left in place
> for the moment, as there was still some discussion about reviving
> compiler support for it.
> 
> The LSI/Intel Axxia platform still has users trying to get it back
> into work order and will not be removed as originally planned.
> 
> Link: [1] https://lore.kernel.org/all/20260701212353.2196041-1-arnd@kernel.org/
> Link: [2] https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git/log/?h=board-remove-7.4

This doesn't exist. Are you planning to push the final patch set there, 
or did you mean to point to 
https://git.kernel.org/pub/scm/linux/kernel/git/arnd/playground.git/log/?h=board-remove-7.4 
?

Ethan
