Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890484;
	b=ZrCTtGbVo4Eoke/XIvt47uBQyNJgEccGzuvxpBRtifFg4n1nWnJDJ9xOxOQPNWEmYpbX
	 ToW9Wv1Q7f0krd8NxqlwHBlqI/nneOc15J9wHQRXscXlAuvnIGDB14IdvDJ08HKnHZuC3
	 m0YpdWB5xWWq7tWdiSuaKHy2SBCnHxZbb0JLczdmNhIEE56RCBn/2jT4MP1nZzl/pyO5h
	 UAfmvcDVXP6jYf1JFdL2yjsXqtW8thyg/VUSfYfvsoQagdiFnPYlsRUhLYEy0YjtKQe7z
	 PumE9cythEyg6o33a1EpZsakUYmyn1z//WDtdcEwMnyixgIkV6WxerlWJhqqQvDoHgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890484;
	h=Received:Delivered-To:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9JqCkucpyqY4o4yKOpzL03hjPnkn6lkvDlwK9QtSpsU=;
	b=EGJs/RBdS3J7LRb5+ADEGtID1PYHKXVDxCeEZ7CQa+6QwwehThxus8JiKDc+v4yWGjwf
	 rN0J/piTPmqJ7RVVDhbc91YfAfS3tl/pzdsDbaGQCzodOzGzKUuUE07/pTALiX+C5HKmn
	 wSVIVD/NJ+h/d55l5n0VkzvgDg6QtOlT9E2LbFJtjmShqTiVf1oZ0CYF/Yau6CuVlAGFL
	 13ivYkThon+iyrMGj4B8keLpnx9IuqOH5og5J5GTR3D7/3dtNShbNHx3szzcelqyTv9/8
	 z1FJdnNyBZxuq/jV58cQWsgEmeak5H6S2lpFW+4ycQ7TfAmYvh/8YtBArGmHyr6AC2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkhF1k7U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B63606A31F
	for <soc@lists.linux.dev>; Sat,  2 Jan 2027 11:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkhF1k7U
Received: by smtp.kernel.org (Postfix)
	id 03C411F000D1; Sat,  2 Jan 2027 11:48:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CA4E1F000D0;
	Sat,  2 Jan 2027 11:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798890483;
	bh=9JqCkucpyqY4o4yKOpzL03hjPnkn6lkvDlwK9QtSpsU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jkhF1k7UrT72xGEuSezTbSUE07d+kW9V0IUuQQzPJmiSfBRMob16dVVJtq7Hh9jvu
	 ojjbl2ctcMDclmEq1vaGhupHZH5WXDW1esmcSO6vXDMrutu6AdUiQSv6ZuJHCkA44T
	 AHM/KsQGaGbb11qfFI5Q2L/ISkzoOoHGE+RLVAR17WXQL8omaRoewtuNRh+6QdVXvX
	 UOLZb836hzQK8ePWvNcMGYRr9gIeIamVCK5JRh/4KPhU+/UeHy2FYNXrXEl9wZc+jv
	 5xEHMlFERhmfv/3oHdUgScJURVgVYW5c3BSTWbNAwixfk4RKZroc6LsSMhQzSZLUYO
	 uvq8E0jQxcOpw==
Message-ID: <3fbc9e8d-053e-44f8-812a-14b06e755e8b@kernel.org>
Date: Sat, 2 Jan 2027 12:47:57 +0100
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
Subject: Re: [PATCH v8 3/6] ARM: dts: sunplus: add PWM, watchdog and MMC nodes
 to SP7021 DTSI
To: Andrew Gaylard <ag@ffroot.co.za>, Qin Jian <qinjian@cqplus1.com>,
 Qin Jian <qinjian@sunmedia.com.cn>, soc@kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
References: <20261229135107.209293-1-ag@ffroot.co.za>
 <20261229135107.209293-4-ag@ffroot.co.za>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <20261229135107.209293-4-ag@ffroot.co.za>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/12/2026 14:51, Andrew Gaylard wrote:
> Add device nodes for the peripherals that have upstream drivers:
> - PWM controller
> - Watchdog controller
> - eMMC controller
> 
> Move the memory node from the DTS into the DTSI; this chip has the RAM
> integrated and it's not possible to add external RAM.
> 
> Remove three board-specific pinmux nodes that do not belong in the DTSI:
> - emac_pins: Ethernet pinmux, unreferenced in any upstream board DTS.
>   Will be defined in board DTS files that enable ethernet.
> - emmc_pins: eMMC pinmux, moved to the LTPP3G2 board DTS.
> - sdcard_pins: SD card pinmux; the SD driver is not yet implemented.
> 
> Move the gpio-leds node and its leds_pins pinmux, which are board
> hardware, to the Demo V3 board DTS, and rename its LED node from
> system-led to led-0, the node name the gpio-leds binding expects. Add
> color and function (the LED is red), and keep its label, so that the
> LED keeps its sysfs name system-led.
> 
> Signed-off-by: Andrew Gaylard <ag@ffroot.co.za>
> ---

Why are you sending this to soc@? Was the address produced by
get_maintainers.pl?

Best regards,
Krzysztof
