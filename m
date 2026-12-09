Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850310;
	b=g+2kQkD3gb06b2IjCKhJ/Dg19dwuyh3lc2YMPoxDdqEuoPn8eJYJTJ1UIqF+tr8pYI4s
	 YKH6NYKZAW6eRiZdMSC/1gsf4PIsggH5Evi25Q7/G/vGtpR+2q0AjHIeXtnQwR7IQ62hn
	 24aPe3Va6fVWDsTGln40EW5/fv7TssG45TxBagzII06X4N7jOc95AI+Bg1h9ifPfg0IKF
	 jCLIOyYabxPp7thbj0LYBWwIePV6Th32EHOR4Vd2fAfQSQgReorxsbfAqF6onL2P3ctHe
	 mAdtb6nCS2neYT3mKqJ9Maqcvou+CTQL2fdTMKWtv7MQiiuK7nwxtS5vX3uejeR6+tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=f60nKPQA0eUYJe6ckGc9yR7FBEjTLviBNTol7UbHd7U=;
	b=avLTutleZhDolCBRWXd9mWhk6BITbfk1scnc5JJcncraebU5+T6Tq1kdLjORBauNgqDV
	 Lj6fVRJo9jEn24LgJhfO7dVAKsHEqS9wrWk0o2NI1FK+qQe4voDhuPknXQSs9+JReCVqF
	 w5jkmUzxfREahSP7ditElzvEWubUtupz8EzgPJKXuGcgsAUiWYOqvzBB2SZEMBEQ9y0hj
	 aveU6wiXMWWmCfPHaeyzhfG4GzkvPvXyCgIffv9uIiRUQgEcncVmdLguTwt3FSVJOc9Pv
	 pGEbwSAfmgkDBLf5YI7mJRb/WT7Gs6wpz+DHi7vRqSLQxkJgMy019qy0PS/+uE1K0aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYCNgBtG;
	arc=none smtp.remote-ip=74.125.229.2
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F55606A680
	for <soc@lists.linux.dev>; Wed,  9 Dec 2026 21:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F55606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYCNgBtG
Received: by mail-dy2-f2.google.com with SMTP id 5a478bee46e88-327b1d5824fso749339eec.1
        for <soc@lists.linux.dev>; Wed, 09 Dec 2026 13:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796850309; x=1797455109; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f60nKPQA0eUYJe6ckGc9yR7FBEjTLviBNTol7UbHd7U=;
        b=FYCNgBtGHc0y5xD5+hh+fWeBfW9kjGwHUsRjBdAySeJvY0tfXkMYLf6hVXOaK9f2DY
         laJIolV23nhvqfHeijbb/EhmL93fZ5gBi8WY4WLiGMaY3/uj9vrJ9EbWyyRCIHoYAUWF
         FauCpZPKVe/m28mvzhrbJbTN2APlwY8zIqrpnvO3B81fXXOQvJb+OlXOmluW0M2ZTQDs
         YNtAGC4nhsJRWe1IzNqspZDJ3B7lz5jqE2XfiA/fvA+55Pg+AnHLoSIPcPSt+o+i4T9y
         tYKwS0HFgDysTSfoklDK0aikMiFs1R1dByjQDTP8qQgIw6VRHauK9cgFSC4sTiL2O3cv
         p7Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850309; x=1797455109;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f60nKPQA0eUYJe6ckGc9yR7FBEjTLviBNTol7UbHd7U=;
        b=kHTTjduzR0M+vJ2mqtc2WY62bXXCtEmwKduQds8nWxuC6+jRadB8y8gAb9kisas+sv
         EOLGuEj331mWne5aONCxk8xC/X4MZZw2N8yNxiWPWIDQelE8/Bmwhy5dRBZ/Bw0mtVAE
         myT4HoFBYacv0/vWDwdJzRr9Y1wza4CmWsL61eD1fWE439gk/et+tVUl5Ddq5XmMcAyO
         sL3edE9noGVsCwWP40FzVCmESU5kEDKJvy7Y75XdnJwnyFg7a80MH1IUTEV0Utehc9yt
         tll4TicUTnrkZlZ0t73ERQGDIwApaFC8IgzKNsc3uo7X9GwrTQPKNqQcy+RvOMKQrTY8
         LcvA==
X-Forwarded-Encrypted: i=1; AL+hErGJzOXmfkkqR5tUosOvjxonnkNuA9rErFKxHUQINsf94x7/4igwH0EF8NbSkCoOqSjMG7A=@lists.linux.dev
X-Gm-Message-State: AB4q+uE37N4PvAzLvh5uUusbWQZh7AkuarJaKMC7gEaoMhuOA1uFLbz+
	1gZh6m65mt1ClE+GnqTuT2qpndD9wV5Py/p6svXjg3+rhthMH31vG1Hm
X-Gm-Gg: AZFdTZfGA7BnmndIZP35UWEeao0Lrjo0ENaHLXUK+ArxjEodFcAJS+9a7TzGuMWBdKu
	RlDQSezeZptiq052UJhdT34/uqU/8xKNMsay+pl9rlVmYdxD3SB7DXqhEcJL+Zv6214hyTlfrmZ
	g7WO4V3mW/1GIh+jf03XS4H0PmvthQx62ZI9TC2Cfa3NRKJInspXHQto+rNYbJswIpts4TdvBVo
	fm+007jNo3/JqCOR8XSvF/r1CS+uBlfcDKw+Gjy+mlVVZUS0j+qcG8FuhLDLmZrgc34tEXaKmTZ
	CtRtekr2n4ELG0ulmUM8Hh947VY2zlXZt7R2APvGisly7F72XCG1q1s7Y1zj/EceeVrPSxVnASc
	30eqmAs47ewMcM5C6K3YpIenxL/mJ8XZmJlui+IhcfaJKt8ME3WWhfpSdGPFPiDi/zxgt70l+iu
	fCV+DsnnOuFgtS1l7ImpHZWQnrgE1Lk+qddLN8okXEer8QMzCwWcb9VG56JMaWwScE0h/yg6kR2
	u+XBFMIbsA8GnNr79NN43lGzG5abmJuoGT1F2gf/5GS1XNp7kHh/+UDXXELEGekB6s8DFW6gfmn
	KHYHsG1QWyGAVg+qqsKjs1aBWTDCc1NTP5EVmyA9/6urgzi7bxr5+13wsRfzBIzff56VQa+QRiC
	6mrJBt0DjHdhnEY4EKqQRppJXQFdT1cw94zX5MM+uA/0oRDNwwQyo8AoKhCucgWSw1TKjtn2AAv
	82fuSYqD/qEQ==
X-Received: by 2002:a05:693c:87da:20b0:386:c850:1f25 with SMTP id 5a478bee46e88-389bc522ed0mr3894410eec.21.1796850309391;
        Wed, 09 Dec 2026 13:05:09 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becab538sm11630136eec.1.2026.12.09.13.05.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 13:05:09 -0800 (PST)
Message-ID: <913e4546-2d70-41f8-8e05-1a68d74abbe8@gmail.com>
Date: Wed, 9 Dec 2026 13:05:07 -0800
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
 <6e65b544-ac64-42b4-a204-8bb2ea0008a7@gmail.com>
 <bc0047b7-b1ea-47a0-b73c-2e7302952189@gmail.com>
 <d071a834-353b-4552-bbeb-19bf4ffae3d1@app.fastmail.com>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <d071a834-353b-4552-bbeb-19bf4ffae3d1@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi, Arnd,

On 12/9/26 06:28, Arnd Bergmann wrote:
> I moved the riscpc patches to the end of my series when you sent your
> patches originally, with the plan to upstream the other patches first
> before restarting the discussion on riscpc.

That makes sense. Thanks for explaining.

> I personally don't think there is any point in keeping riscpc alive
> when gcc-8 drops out of the list of supported toolchains even if
> you have a patched gcc-16, as those patches are unlikely to get
> upstreamed. The lack of atomic stores to 16-bit integers breaks
> assumptions that both kernel and userspace depend on these days,
> which is also the main reason we don't support Alpha EV5 or
> earlier any more.
> 
> Paul McKenney was particularly keen on phasing out riscpc from
> the kernel in order to get to a more consistent memory model that
> applies to all CPUs and have the ability to rely on 16-bit atomic
> stores in architecture-independent code. The SCSI maintainers
> in turn want to drop the acorn specific drivers because these
> keep getting in the way of treewide cleanups.

That is a very good point. I was just thinking of this issue in terms of 
missing instructions, but I just realized that code could get preempted 
in the middle of the replacement instruction sequence. I'm not sure how 
I didn't think of that before.

I was not aware that the Acorn SCSI drivers were making cleanups harder. 
Thanks for letting me know.

> I was also hoping we could remove riscpc along with sa1100 and
> footbridge because that frees up a number of features that are
> only used by either the CPU or the platforms (OABI, nwfpe, ISA
> DMA, Acorn SCSI/network drivers -- the total is 30k lines of code).
> If you actually use yours, I'm happy to wait with sending
> my removal patches until the next gcc update forces it out.

Neither I nor, AFAIK, Karl Mehltretter (who wrote the Risc PC emulator 
capable of running Linux, using an LLM) own a Risc PC. Risc PC hardware 
is vanishingly rare, and when it is available, it is very expensive. I 
was doing this for the historical significance/coolness factor.

I was planning to ask people to test on real hardware before merging 
more significant changes. (There is an active Acorn forum where I could 
have done so.)

Given the fact that the lack of ldrh/strh likely causes things to be 
broken in subtle ways, that none of this has been tested on physical 
hardware, and the associated baggage such as OABI and SCSI drivers, I 
say it should all just be removed as soon as possible, preferably at the 
same time as Footbridge.

Sorry for the noise caused by this pipe-dream retrocomputing project.

(Side note: there is a third-party CPU card called the Kinetic which has 
its own bus and memory and is therefore not subject to this issue, but 
it is even rarer than stock Risc PCs. Linux also does not currently work 
on it because it does not know that the card's memory can't be used for 
DMA, and the fact that no one has fixed this in the entire history of 
ARM Linux indicates that there are very few users of Kinetic cards.)
Ethan
