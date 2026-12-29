Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798551669;
	b=OybTkzcWdsfyF15ntuabKHMCJGvEAxtIC1PSBks4hXcLacODeyGuAkoG/FLD7eHkW0xi
	 bCGJImDgW0oQSLW2jozb80dUWtvzKDgrD6oyYL/JPISOM7LqhSNROOy1XS6XeqWyj3LlH
	 7tWxnt+34bHZnGWpbFKH1pbmI/FqgU+GYlIg0utCrZbI0i0oVMGDd5A3eglFMm4mPjlhs
	 8Sq62QOBEGW+4JhTQ64ipwvqqjRwaWTb4OnIPjUI1IsJ8fzB+K4ctK3FgnBOzFffz5nRc
	 gv6u7NidHyj5+YlGRjxkRR6TvXr1YcLW98Ufbndp6xNbrLTgyqMiXRa7Q3wNIfq7MFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551669;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type;
	bh=ZwR/p4wOydpl94zonLVT2ByDf3oLt4KjzKOb1tzJjfE=;
	b=lGFeL7pwa4GmG9+wWOl2Ob400j/truoK129+h1f/xm81Ovp0otDGMo5waOjog7dZkknc
	 a4ykEhussIbCqqZOWc2ADzeXyst5Dafrf6obgXJ5Lsx+TQvGiUXfBZ1a0KcQ64SaL6YxM
	 q1RaQzDdZ9rtXJPRsWMHt0umm7rU+0Iczlwl/BgawqsqJshMTmnUlYidpWZYob/AdBIqn
	 6URZnrtXG/DCrNsotgZXRUsXONeTU2wdlA9TwLWmiGTiX0EgMDw1GE7MUUK7/8O9zVou4
	 YUtyFoJTbkv1KourJRb5k+dNIZ5bcer7cwA5PylOuKol7Kl4ZytSncnT8tg2KPpVJAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iQ5ZEE9a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946C1606A31F
	for <soc@lists.linux.dev>; Tue, 29 Dec 2026 13:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iQ5ZEE9a
Received: by smtp.kernel.org (Postfix)
	id 4651A1F000DD; Tue, 29 Dec 2026 13:41:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798551669;
	b=K3wL9M7g/MoUGxUM+647yEVzFagcTios54XGS15slQ/r9o5JYtGPwAI5b86MHMPByB+q
	 xyVsYJX1BvwzmgArIut+tgnCcjE30DuavT+BXBj/gPxI2ti/LsxPOTCec5Q+rMYvOC9cY
	 UGBEKHqs4ulJlW4Y6F9TvtevgaZWyuzGtSl/J4huOBxGAq/30iy73VgPUXTZr3jUq5C30
	 GJMXgd7bqrWPtSAC6eODRkYcqgob/QE6fyK8jIxwqCy3j08I0yTSufAWROnW0Pewwms9c
	 re3HTbBOpF8wHqD0nRqlneEjAk5RG9Dsqs85pvcn3hoVORBU21FiRQFtQwr9mM3Z4Mw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798551669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=ZwR/p4wOydpl94zonLVT2ByDf3oLt4KjzKOb1tzJjfE=;
	b=MmNoXWwPN9gjhPVzgTyvmb0CYw9PhJQVxAUnwchtjW/FgPvNWRqcSWlY9qQkI7aLnHLK
	 IISV1H5F6rAjzJm3Y060WQxK59zhrUTnhxgsi3c5IlIW5ph7uvzjjK+ff9zXeF3wprxu1
	 /qxlNmLPKJ4J1xR/lavpPSKgBuJV1q5fXcN6w+CWImiptJQnrF1hLXhgMqFoNggzz7dWO
	 vLxcO3Hp8BUtbMVauewP85xRa8SaP6bPKJJJzZn5tTpFoPl18kxiRExzmm7TtdxaJlgxE
	 0a8VL0RH5wQ5ViT1hglsPdKvHrAqYjkJe3NBehioJbhimxmt7UUfTfr+t7NaSWEC9Wg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iQ5ZEE9a;
	dmarc=none header.from=ffroot.co.za;
	spf=pass smtp.mailfrom=ffroot.co.za;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 648961F000DA
	for <soc@kernel.org>; Tue, 29 Dec 2026 13:41:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=ffroot-co-za.20260707.gappssmtp.com header.i=@ffroot-co-za.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iQ5ZEE9a
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 648961F000DA
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=ffroot.co.za
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=ffroot.co.za
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so11722591eec.1
        for <soc@kernel.org>; Tue, 29 Dec 2026 05:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ffroot-co-za.20260707.gappssmtp.com; s=20260707; t=1798551667; x=1799156467; darn=kernel.org;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZwR/p4wOydpl94zonLVT2ByDf3oLt4KjzKOb1tzJjfE=;
        b=iQ5ZEE9aKIIyzE5Ib8QwgK2m3ScYaFjPbdpVstwcd9XfIBhbaeWMBQ8QKwcG+1vhB9
         Ck8Ifg+sE/dStPFLH3opVPx36UJu0K+gzxhiOYKwxFPrSL+joUwxC4+QlOhHbg8ATmhH
         zffXzV9B5bA9ZoLv8I9QKzxTo7dKRPsf71BcwycRUu8fjQjh5jrjIzZsQ0pmhuJlhw8I
         G/4/1nLmnJnQPnFXBX3WXK5Xb7p8J2XRf9VdkJdUWfqNgjRTGVN+4VYLexZx2A/mkBUb
         GLi1vz6Q5hV/ISLcKGTLvhzWfuptaDJ+bWchMuJuhWtG0f20TSrZYl44zIz5bhTFHkIp
         S+ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551667; x=1799156467;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZwR/p4wOydpl94zonLVT2ByDf3oLt4KjzKOb1tzJjfE=;
        b=oegdA7ceOZYPt3iI0vhwJqeG2Bkmc6MLw1xv7Wa+Si5lFrGHEXijPJOFXz8UiHDwsb
         rUEXDRn9mBu/ryvbIJeERhU8OuV28fW+dFDzmLhoBVCVs/8E2+FlhabeQIlxGlUS9okF
         4mK/SK1hKcI58ICRcuvb4Ng2lU8nIf2MUJkmAb3LpXoLf+jonToAg8V1eF5rmWfUIN1U
         qzkPJ4PjDklAhElfod6Wu7GLNysioQcZfNJ+n1ksU3ivnz6EAgLeOKl0OHmKB1xHzlRA
         Qc5FDTWX6scf/WS+Lw7pLFtJ6GB3OFEEFe1QjmlX2eWKa0rTL2EQlQDfZeSMkSzk2NKj
         +yeg==
X-Forwarded-Encrypted: i=1; AL+hErEEih1cXXhPiYSN2f5VHzpCXZkCSsyperagYDks3YL+Gn70RF41X4eD9zh3UkIJyPOvVvg=@kernel.org
X-Gm-Message-State: AB4q+uG1tYEex94L+rX6gzYCJHdiGEs09ojEAa7YG6Hy6t6cThSrL/UB
	pORsOFeX0ZNUOxPLNbTcCVFpR+zYhg8rhimeKcrfEOI7n5wjzCZEqpC2eHlB2V481Nk=
X-Gm-Gg: AZFdTZdRkHgnxCiB+FA4ZHBpR5O1mo505KTdWij9wroTwP2MlvEU8EAAyEEMfvBZtXJ
	VDqdo6v3tMlS8geeoLTLyjbXA9aMM0En3KY9Vpjv8EvqhCCtX5tJSVlpKqC/JFKHT4AEJw7Tph7
	h3s4+rI52o4TExlIwmldynyEZ7X0aP6OcVfG1tOX9wNmDPu7ijQJXVvbW0FvrMScIn8JZBokIXT
	+B+20FuiCCPqh9scy5KjzGCY0EhgtyZjPlCZO0YtFSZ8lzRLP7eg0HfNbqi+mSYsF8kCB48P+4j
	axE976y3ScbhzigrR5nO/kTeqO8mA9Pll3rkCB/50DIHQ5i+z0q4AeTDYTaiDi6rfLglIocXyP5
	6rT4x/P1EmfOtjCHSXLgsPk/ij0H6KxbGl+8J/LSh5da5TSdyeDwyypleMk/3hZIGr1shOP060W
	Hm0/UjmJqeSkm5r3Kz+EWFarDYXPQ+4i3mk5rrY2um7g2lCTBin0VpObRCkXCasYqD7I9p3TdlK
	XFIa1q79aKAxKiln35PhCeRkFQtO/jnpzzOHplzdJnbffK+e7kEvofW7pYOt+3geRdHVvMU2zLi
	R6UdVxG5ab21elLrjncorbs1aspnJ9XBBf7sDLLD5P25yZ0nikDwD+TTod63Ck3VP8lP1C7Asq0
	b4/aIGyitNA==
X-Received: by 2002:a05:7300:d505:b0:38a:45de:f6d6 with SMTP id 5a478bee46e88-38b279671a5mr32082601eec.19.1798551667487;
        Tue, 29 Dec 2026 05:41:07 -0800 (PST)
Received: from andrew.office ([102.33.165.38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm46612076eec.14.2026.12.29.05.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:41:07 -0800 (PST)
From: Andrew Gaylard <ag@ffroot.co.za>
To: Qin Jian <qinjian@cqplus1.com>
Cc: Qin Jian <qinjian@sunmedia.com.cn>,  soc@kernel.org,  Rob Herring
 <robh@kernel.org>,  Krzysztof Kozlowski <krzk+dt@kernel.org>,  Conor
 Dooley <conor+dt@kernel.org>,  Russell King <linux@armlinux.org.uk>,
  linux-arm-kernel@lists.infradead.org,  devicetree@vger.kernel.org
Subject: Re: [PATCH v7 0/6] ARM: sunplus: add Tibbo LTPP3G2 board support
In-Reply-To: <20261229130311.189856-1-ag@ffroot.co.za> (Andrew Gaylard's
	message of "Tue, 29 Dec 2026 15:03:05 +0200")
References: <20261229130311.189856-1-ag@ffroot.co.za>
User-Agent: mu4e 1.12.14; emacs 30.2
Date: Tue, 29 Dec 2026 15:40:57 +0200
Message-ID: <sa6bj645hna.fsf@andrew.office>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Andrew Gaylard <ag@ffroot.co.za> writes:

> The Tibbo LTPP3G2 is a board based on the Sunplus SP7021 SoC:
> https://tibbo.com/store/tps/ltpp3g2.html
> It is the platform that underpins Tibbo's industrial IoT products.

Huh.  Sashiko's spotted another two wrinkles:

  https://lore.kernel.org/all/sashiko-outbox-291584@kernel.org/
  https://lore.kernel.org/all/sashiko-outbox-291577@kernel.org/
  
Sorry reviewers!  I'll fix them right away and post v8 shortly.

-- 
Andrew
