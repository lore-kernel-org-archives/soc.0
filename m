Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796515471;
	b=QAp4/hrdpiB+ABrLZkd40kRG/q7pQv/w3+YKYVITB8k4ZUhiQDmaawYmaCU5BTD1b7/I
	 YRITaNe4VbtxhUtpFViG95MbTl47Usds/G8VIWv454AhJs8PK4r2Dqo9tjX/pBjzRBvKr
	 ss/QJazRdB9GZ4qcJdQnEL51z+TKSHsDruljw6f5W/PRVBRCVIAPr6g9t30fBthRwt5V+
	 LllXhg0tUHFqNnwtMpKfvGbmyKhQxbO8Yb9Afc7yEONxmZa1JwA3W5nUp9TPUWeZdtuQ4
	 VX4b18HYrgbQzQDuBI2J/AbLXhnwyPcd+LeAc82QBAmVpl0YFUefrTZeOOECaVmycnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796515471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jUk7nmQrDZH4odEwQqSq8haBBsE1dsPlY7GsSnbI4JU=;
	b=IGDOVy2mi/TzAdB8vqW/WwN21tSJBSEBWrX8zQFMYNDr+FZS3MYclzXLzPLwJf2Y01uh
	 +Pd2u06+ycIhxawRiNyF0W0Lr6vnszLc/6m8Riq9K/NEXNbHLr+9QNLJfiwSpcUXKJvfA
	 b0Ikr1jI93qF/0094P/q5RdZ1d+MWD4Ybk5QmdGEvI7JBNLMnDL7KK9LUt61RMeHx9PvT
	 4tK75Wsc9DDzxSBQv9AosRk/dOMMbf/OI8cPV0kyyu61BEWd5BSQBdcCwl5bl92z+KjgQ
	 QCO+MajxPpzAL9awMK4+Za1bc3cCVdVKy9RcoW4rnZ5/NxWv41Y79TzFKSKH6rBaVaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEc8Wi5e;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51080606A31F
	for <soc@lists.linux.dev>; Sun,  6 Dec 2026 00:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51080606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEc8Wi5e
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso2636910eec.1
        for <soc@lists.linux.dev>; Sat, 05 Dec 2026 16:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796515469; x=1797120269; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jUk7nmQrDZH4odEwQqSq8haBBsE1dsPlY7GsSnbI4JU=;
        b=EEc8Wi5eCTDm84JcWCbUsUbtjK1rcvBJG/iEL4SRs/2hsdi5EMYsPoYNciMcU5rn7u
         ou2IJP/dPaqQpRcyynG8jKdgX+cCUGFbDCYF/L5CCOYQrnVdX/DhRDnL3FLX8x3q92k/
         xM+PJ6S7AaPuQceYnSOvyZe0qMTi/VWqB+UQfUQpMemglWioUGIm989ak4ipK+lPR5d6
         1wfn+hpINA3Ak5OfpNsmOZf7nkH/YEmrpJi/ApFQYuzXvOjI/eMfzM1gmVxy2mL6YKdK
         HIICYpwg4A7v7pIbkYJ+nMlvdsNW3sX81Ku5FHbathd3ZvHxUqBLtQKoZc1ieHHrH17D
         Dbnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796515469; x=1797120269;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jUk7nmQrDZH4odEwQqSq8haBBsE1dsPlY7GsSnbI4JU=;
        b=q0z7gduVAVoxqQ0m56FbOyoWkOqVIbwQX/gMaJGpbUvmVn5hRz7QPFR5vybcshWUxl
         JkCelnwU0qHq+cZ4WCeOkLl4vTuF9CebmXNDgRxJdoNvtpKFSLAgcTjq9E2UKe4C16hM
         1oRCqjrTQFuPzzeTQrP8MOVm+AJeh8lIIs0nl7a8ThHbbrR9ayiN9uPgutV8FkJ7ev2q
         v9HTbA6HKBrRRgMqW9A9yqiAhj/r5CljHY5m/tMA9ujXRcBx33K6JulWqJtMNHWCfuy4
         Oj2EsGTVtHz6E4RVg7I8lxlh20atFxOBophZTlBvF+As4CTJNmb8A3R8B+Iv6d3c7zU0
         ZrcQ==
X-Forwarded-Encrypted: i=1; AL+hErF46S1eKJXUIi1V2Wb3TS9S6rhiWDyhAJDsZcGf9I/TEjdLI/u956E4Gt7O8Hd7ZeP/Rg4=@lists.linux.dev
X-Gm-Message-State: AB4q+uE+FT0og4krsz431hMpsB6zBJ1Xms94MExeTTRK6J+MYQFO+6by
	P2HK0zlz8zOCw2ki8H3m285DL2LrobFRGJyWg5GgyCd7k68oAmYg+Lex
X-Gm-Gg: AZFdTZd2gl0iIPCSltDaBZtyzvbJwinussDeKM+I6mEirZWk5WE4d+u6IhJgaJwVePb
	H7MWazgxmsVS+HXqfvMAKH1s/EeCG397VeYyYVLj8ZEdpVzr8TyT4JZYzHX2JD11sXw/Deq6UPY
	8ZovOF0VjDlAF6ISG/nF93zM5EABUViGJMJgUA93h49IYbvoJmfR5n/rGCTwifgpTtbkt2npoWs
	5mti9vfRMRbMBfayCAxqukBS/BZ15wxNPdjUzeDALLq401JeOGv0XuOoT/dMAUFff2QyFHifZKX
	FFF4Gor0LtY9eaiErZbFQFcP7PgsNEkjhtp1w2NXtNv8Wuw2H0m+As2ovGnhrDXGuoJKi5QfvsZ
	rp8Ba7UWGGlHYlHk4gwNtmgkcUnRbV/PindzQMGE6/LuNsYTPTL1u58h231hG5U5EwMsoBwbK9l
	yn0nYpw3hdtKM7V5xJoe6/VIxVpbxOtrIzWsvFgVLJarzxF5C8ykJ49GazGwdHZqg5v9i8Hq2+F
	2Y9TslQEfJqBTkBRZyw5ShJ4woQOlPRcSWGIzvflW3xNncfh3l0QxO7i/9XrzEd02Ir3hQij0TH
	zPxzGffXrl4DEibpAGkqv9pF42UZ2v+fMqPq9hraYRIQ108dwTxb/x1KDlQoLQgjf2/BZPJG0Ti
	WP/sphMhizt71JykLQ20GUbXV/qwW/Og9ucydKWUQ2yxqEcMFczQBMmuhuU+AJM95WLNaJISmBD
	rnEtq4B2zs0ZzTlqbym+ggQJT5+NK/ePE=
X-Received: by 2002:a05:7301:279f:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-387521de23amr6622312eec.30.1796515469355;
        Sat, 05 Dec 2026 16:04:29 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm38320144eec.18.2026.12.05.16.04.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 16:04:29 -0800 (PST)
Message-ID: <bc0047b7-b1ea-47a0-b73c-2e7302952189@gmail.com>
Date: Sat, 5 Dec 2026 16:04:27 -0800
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
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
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
 <6e65b544-ac64-42b4-a204-8bb2ea0008a7@gmail.com>
Content-Language: en-US
In-Reply-To: <6e65b544-ac64-42b4-a204-8bb2ea0008a7@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/5/26 15:48, Ethan Nelson-Moore wrote:
>> Link: [2] https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git/ 
>> log/?h=board-remove-7.4
> 
> This doesn't exist. Are you planning to push the final patch set there, 
> or did you mean to point to https://git.kernel.org/pub/scm/linux/kernel/ 
> git/arnd/playground.git/log/?h=board-remove-7.4 ?
> 
> Ethan

Hi, Arnd et al,

I noticed that this patch set removes mach-rpc and the Risc PC drivers. 
I submitted patches to the ARM patch tracker several months ago to start 
cleaning up mach-rpc and removing special cases for it, but I have not 
received any acknowledgement of them, and they are all still listed as 
incoming. They can be seen at [1].

I also have other related patches that I have not yet submitted because 
I don't want to submit even more patches until the ones I have already 
submitted are handled. Crucially, they include a change to detect GCC 
support for -march=armv3m instead of checking the GCC version, which is 
necessary to build the kernel with my lightly patched version of GCC 16 
which restores ARMv3M support [2].

 From looking at the list of incoming patches [3], it seems like other 
people's patches are also sitting in incoming for a long time.

Russell, are you still regularly using the ARM patch tracker? If not, 
how should we submit changes to core ARM code (which can't go through 
the SoC tree)?

Ethan

[1] https://www.armlinux.org.uk/developer/patches/search.php?uid=4435
[2] https://github.com/EthanNelson-Moore/gcc-arm-retro
[3] https://www.armlinux.org.uk/developer/patches/section.php?section=0
