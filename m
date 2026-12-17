Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797491777;
	b=HuylW7cxZSLRyjMGZ8J8nsOuInuxW35sDnPWsxGN6TMsRKQvOv/YXzRACU5QbVqEQxBa
	 Jb7gt1048fHZ5Qcwzr8k0MQMFhP+KvhRN6NcOgeedy4URqScfvwF9U9xwF+bxHPgGOQes
	 KOi/OxkI4kV3tPK2EX+unHtHkv96pBWo1ilVnPcm28e5JBplE1B+ClB2L0fRurRJSPImu
	 ftOG7q3zE0CKJ598feMW2/NNZ+9glw6e5+oX98YUUBcICuSJNWyLlxeky7cwtfXpqf5Kg
	 hKi/I1jqEhwknMa/3OskRtTooPcL/KOePlxSKXWweg9yIQLm3hjg0kl2hjzJCys8sCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491777;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=;
	b=C6K8avo/6S2Mwvdsqm/HdyuSmcMU6EgMOAn40GHUUuuq1a8VC6aIYLhjeEHPY2JbjHQe
	 rrRCYuHwAueBxWqMe51WV0HWNF9FizIMkn5bLjGFDzusj01zNQ8ep/RMbWIP1UwjpTTIf
	 XqUmvd3hXUcvaeNUfLjmRG97AzxTjrcQkeBm4gJeor6NdlJ2qgM1bssIGlknBE4omEsBC
	 qM8IeRwrJk4r0bbz7PtggB+Uq6klYLTiD7ph/FSFNQNaQhsQXJvYk+sUsPIoB7qe1dKQM
	 y73fVLHdPctV7tkx7y2gF6d2L7MMUWJHtWbvwdQhqka/1J9PeNaAmWgU2am2v9vZwtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9aqJaCs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D65C606A334
	for <soc@lists.linux.dev>; Thu, 17 Dec 2026 07:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9aqJaCs
Received: by smtp.kernel.org (Postfix)
	id 901D11F01564; Thu, 17 Dec 2026 07:16:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797491777;
	b=op2ItX/LKJxbp332eeBZmvWKdqb04Pzq/4gSi85PrersiCEcxOjMMGe7ijMSUlPVZoo+
	 qW38071er3JQFN2NidK8PPSH/eYH+cKRxnUVtny1QzAjs46e4iO2QMzyxOLuwy3JGvyxw
	 iK94ZWpvJOqeyW0W3YJkc/XdRKBv8Ibs97nFMGwB3jo8ql5aGUdahlEMioNv/TijOwb/i
	 quuHbuFYFWDkIs4yQ5AJp0N6ASmlDfV627lUkyIXHKAkOab/dNLYdVOJVAaVjT8FUZVJC
	 SDrMxIKPDj624baI6Z6xaXvtFXqwWTDsYdz6tI8MM1B1X3hSkSqxqX2YkqJzTuk41BQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797491777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=;
	b=tqNl9WVslAVdY1Yy9O3v4OUNb7ApGOj8uQcIHs3uJXanrqY6y+dkj8lS8n/d/mMDGFdC
	 FtWpnnUwFyru6FHBRq2M9GxhB3zNXDBonsDRjpAMrf0/98CicVqZiHLWgHhAyVzFGJ1DU
	 g/9CkWLMf5iXooQb8JANm12CfwD96cMUy3tQiwOTqrMpNIOvS805/FZLDIGg/XQINVp9Y
	 rgCF/L2fH3FC4Ai4jPX88UGA/vqyBGvT+CIWkomQE6RUl2kMlUPVJ5+2HKzMMYO50EnRR
	 WpKaFUxF9ZTJyiVtwN4g5llWyLbRmKxBOzGVtk//tx/mSwDwx9SK2c+CXDtZSVTWvAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9aqJaCs;
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D72B1F01565
	for <soc@kernel.org>; Thu, 17 Dec 2026 07:16:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9aqJaCs
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 7D72B1F01565
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so3912585e9.2
        for <soc@kernel.org>; Wed, 16 Dec 2026 23:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797491775; x=1798096575; darn=kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=;
        b=E9aqJaCsuqdXH4nx61FtaU5iovDxhHR1Y7z9Hp8k2r3/FC6O+bjP88Jds2Bg+rX9pt
         D1OMr8twte73zTRgjI/jxktyI9WBZJ7nNkjwi8nsBm2xcwr1Xjfp88E/tGa9CWc4HOA/
         ytUc0lf2FskGJ/f9C9dKoCxpwVEi9NnvqTNTS5zD+M5mj9en6dhDxcCs2j9cx7N87hrM
         cPYKgL2vlDjGFkNvu96wBwtspu3aCl5+/ytsVYfpGkr3j5Owr6Nqq/jgo5DWVmfaqICa
         yl499t0vPmJ/UH+CtT9/jP5L1P4hWw8zHadY2JLKjGp+hRRT36rtLqw+Pt/q0Vkq9MOa
         RCtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797491775; x=1798096575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=;
        b=K7nqe4KxVUot439uP4a8mZd444aIkDmoBh7Nd5TWGcBDxIT27NpRsUiGsRTPHk6eAY
         0s6C4sfTPRUv8gHuhFmIkL3r6mSnByf/PEBpji3eZlRnCM+DHU5Z7xQK2YAK/QmYy0/P
         7Mm4pJY4e4GCW2CCfNp+2eTHvG4bPQIB6Mqm1K0hoODmj/IT0FKeji/UaC+NO8qD5BVP
         K5FiJYTu5GfZR0kXg6qj5CUfkMhhyyhlQGUrvlCu5ow1Qea8Bs0X78T7nwE8L3XD/8/V
         DIGKwy7lbb/b0Dm9QqoqalU7EupWtu18vlGQvo9nKFdWiYXTvsTpG7JkA2IUMnCB/JVu
         9GBQ==
X-Forwarded-Encrypted: i=1; AL+hErHlTl21t7zyaXnfekQaWnaFSr5eZAX3WB8z23ecpezvURB8luWfSGLxMdH1cPLPj12bjnk=@kernel.org
X-Gm-Message-State: AB4q+uEKdpPdoS0hGQ2WBZgciaxB/EPVqjwunMXkEmBWMlcvJGf0cAoZ
	RDoUh1rMuj42qsFb8jvVB+Gp7D3kS+80xTMXQ6gDZ2rxxXvXAmOScC/5
X-Gm-Gg: AZFdTZfB/Fw+ZiQ+7P3mhxWIeHSDeEH754Y8oJcffzNfrTI1+sxmiOtWcECB0Rlf67X
	t0duemcx7Tn3yGZwNGPnYbpEzoXf9bwnbPFE9CgqfWm/u52H/ZG9EL3TqkjU/yuwr1ati9ZJVk3
	LCNiHhMBUMWXJcnK9C3O3N+2/zY6L0Jd3aTVdEzlVYdGwwY/+fy1L8az7dqYlRI2jrrVI3k2PEO
	bPFxZes/Uu3rhvOhjDHcATB4vvOFK6RySFzVqStI+s+4R4uXp+OUMMZfqxmoKYI6J3on862ZP+b
	LLyXuSQ4adpPs+E6mYYumxYOzS5+/eov2Hle9G1uxR292quh6XTI5VjxfLA96Tb9Jb7aCAqA8lw
	2yg+zhOW/YDMqS6BdGjdevXNcB7m/UP1UbQqihtmh1V9/8PtPdNOyZObBhjpmd6zqiMQ8MogqSe
	T/Kn/K/iaO6/JAC5LgUG0Qk+B6q7GZna6+zTbQZAIosnGSVUOnWACfIbXyWrz1o/bDUnFjMyztM
	HyIEb5v6MUNuznPZXoCdb+iPMaKcyG3kaE8r+rWmc0mCMwgmv4XMfdiLiqI2V1oMIElR/uohF5A
	+qERaqOPFHjaCR9+NlO04xkvJ9PBzbosiZp+lv8q8aXCByjx6W67GczDfmTR1PY=
X-Received: by 2002:a05:600c:1d02:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bd9e0b40b9mr14416865e9.8.1797491774768;
        Wed, 16 Dec 2026 23:16:14 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm195157305e9.14.2026.12.16.23.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:16:14 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: linusw@kernel.org
Cc: lorenzo@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	lee@kernel.org,
	u.kleine-koenig@baylibre.com,
	ansuelsmth@gmail.com,
	mikhail.kshevetskiy@iopsys.eu,
	benjamin.larsson@genexis.eu,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	soc@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v4] soc: airoha: Add EN7581 GPIO system controller provider
Date: Thu, 17 Dec 2026 15:16:06 +0800
Message-ID: <20261217071606.366715-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216092244.125599-1-shanshanzhang711@gmail.com>
References: <20261216092244.125599-1-shanshanzhang711@gmail.com>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Linus, hi all,

Sorry about my previous replies. I used an AI tool to help me
organize my English, and the replies ended up sounding rather
robotic. I also didn't give enough thought to the architectural
questions you raised.

I'm sorry for sending duplicate emails as well. That was a mistake
on my side.

I've decided to withdraw this patch. Please drop all versions
from your queues.

I originally found this issue with our static checker. I don't
have an EN7581 board, and without hardware to test on, I don't
think I can properly address the probe ordering and device
dependency issues or justify broader changes to syscon or the
driver core.

I'd still like to leave the original finding here in case it is
useful to the Airoha maintainers.

The EN7581 pinctrl driver obtains its regmap from the parent
syscon node through device_node_to_regmap(). If the generic
syscon regmap is used, its spinlock_t becomes a sleeping lock
on PREEMPT_RT. The GPIO irq_chip callbacks can access this
regmap while the raw IRQ descriptor lock is held.

The potential locking issue reported by our checker is:

  raw desc->lock
    -> airoha_irq_unmask() / airoha_irq_mask() / airoha_irq_ack()
      -> regmap access
        -> generic syscon regmap lock (spinlock_t)

This is a static analysis finding only. I haven't reproduced it
on hardware and don't have a runtime stack trace.

Thanks for taking the time to review my patches. I've learned
from your comments, and I'll be more careful with future
submissions.

Best regards,
ShanShanZhang
