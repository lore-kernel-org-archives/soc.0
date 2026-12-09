Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803369;
	b=to7C9W5OL14S4SiAbrG6I8FmrApcgqgZ6czyWkWX0lyrI+b6iLD4eA8L1P4mLIWzCrrn
	 TNOOFz/KDywsw3jBz59dS0Jcv/+f7R2PN+KVXpMkqNOhWBEov907hlAsk4CG8uJ8LldNN
	 5eB7QWtLEA3Iv+9E5o3RiNbHL7zQm6uY3PWsH3Eb7hw53IJVbbLPEoXkKhrqmQT6zHs29
	 ReZswaPUBTMks7ievBpq5hVaX66d8mreoN7Y7bxXHbTRrv2b9M+BsK3J+d2e0heO7xOGk
	 SrVQPa1wL6cNp4L1+MCC9kCRpSemionwKgzafEvGkoLt1fdoTzui2/F0YYOsE2A+GYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eBejn6+4vXvdh6py0IeEy+DGqRFrVG0aStNUCNaZl+I=;
	b=VlELK20c1vahcrYVy2P1WW4SQortxivYzJd5ygtit85g2PqJbxKB1+BxFD+mzPhA/2az
	 /cszwTMNNYIAZMfnfq2J9felqNpVkQC/CQjBe8bi9jGCkJOVVlgluud/QtenVYQM5OpUW
	 pu1mwgf8/pXxsfkgWEV/BpMQc4uiwN5cOdPjYhjNqGs/iysHWB3BFvk1YldFXXSJth0gN
	 OWRxBpZ4UBWGemEQELB0qVCwAC/QX/lo25v/288jQXDSBfpvXjoCOEuoVxYKDNwAkoOrk
	 lCTaIK1vbRLnPIYI6ZxiXMPieMsgHjoSPP6ZQnOcjMuw2q4rX03aCyiTEQkaDg9gEAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sCRVPVZz;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEDDA606A32D
	for <soc@lists.linux.dev>; Wed,  9 Dec 2026 08:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEDDA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sCRVPVZz
Received: by mail-pj2-f9.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so183908a91.1
        for <soc@lists.linux.dev>; Wed, 09 Dec 2026 00:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1796803368; x=1797408168; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eBejn6+4vXvdh6py0IeEy+DGqRFrVG0aStNUCNaZl+I=;
        b=sCRVPVZzzeozmbTO905aDPyg++5CRhKuM9LKCXC+WsV01serc+qdftQfecU5iyenvd
         20r9HFylnzr8O6U5wqVdsp4dkpNGhw3bnNMNu7gY8PDID4qed+u9UzyfzaflAbA1+Q6v
         +afBtoptgSVuop5gy++4v85d3jEI+h1z16NtzaaSxja+UDYDqXhhH/BbOBbavbISwidZ
         AktYbxXn5RNGTus/d/LfbKS8ka/pYrjn/oXA4ynRUAEGswKEgDXfdw8W0LQWPThKKKos
         XsK4Cw0V35sBQXFoJuAMMXW105X9o7QsAhb7vq/q+k6TJLH2vHwuG5II5vT5+Ch5GQYF
         NqzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803368; x=1797408168;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eBejn6+4vXvdh6py0IeEy+DGqRFrVG0aStNUCNaZl+I=;
        b=SZJ3MhABULtmcHgkUq6bRiXUd+qToh6IygRiE5XaPf/yPHYSBnOoAmU47b5iV9nmxC
         asApcSpAD2D35V4lo5iYQQtyvEXZR2r0cHvDbuYzX5hD4+32gFQ98dvy+BXOksr5s9Yq
         Q+orCBzNFZY7+hMjGrh0RIcH1U2ezOKIExhlAPkmtmtoBGTm5V6BaygTfTcPlDqEYOhI
         Dk39xpHkiI2/8/hLkGowVLBIIoAUMmbQWrOmnF+CiA212T2rYBeoWWv+idcP/YT83TOW
         TiO3JSiXpsOwvHi8RMCVt7vcVv68BtQm8LYL5FEplsfSDPIjUWQI29q8+TaVWIfT077P
         i6Xw==
X-Forwarded-Encrypted: i=1; AL+hErEoYyp85cvdsuc0pnYh3zGO3kmcf1yd1I56wxOXUD5rY39nxDTZFk3cwDy4r7NLOK9/YBQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uEYea1HjNpuux0r1aI1HvYaCIasJIwFWoRYi1WdSacRflJa88m4
	1fhdQ1mxtldGFT3BjsKCS8Fd57brYbgZiPEysjaev1yYbUow7+qyenwJlOs6hx+LDA==
X-Gm-Gg: AZFdTZcKfK5QQrzeZP+T1awDvI94EPi80l6B0hSa8Fwkv/zhGxYTOCmVKnP2adzz8rt
	3t+YqG7nBYoiTcvbVG3AybsMNpapc9ndHp+v2xV8Qq5Y7x+/MJSx9bMh+Q4KTwquDPSkvbpAJu+
	bkyUwOf0HTDTxVA+Ne/7pLWu7ICRcdo2suA0+9bOvP0uQkr5IViYBLRQZKtFoaXDY7eZGuFuK+K
	A2t+7Zp0IdszbBG4JKnWT+3KXioTkNmqpS0x6rYCDlXL53evE8KvmPpy0+qy+LD7jyQLg7Ml2uA
	ARM8Z858MXALfzNnur5wpotLcWBwksey27GDX9Ww6p+kaLrY8lxadgjudCF9vL7KGolRYY9UZ1c
	11q3YJNQIiTEp851YaLf8CHzGD9ZWfoWdUsz98mKrpLo+djGnvoRpWeLL6xLe7K75u5MHPoFV5T
	j1rem1OkuQXVGeli07KzL9wt3M988gxa8CkWnhJPWVIJyoslFwe2wQmsOCgc+qL5OgGXYJUJCg/
	BCOCVx6kV3fr/o3D6xA7pEnfWc4WmTIa04UJU0IER3SDvskFMkvW1Ab947FiredJLsc1nBZErZe
	RrbyYiqrdbJwdd9UwGdpQCRKO+TF/r1D3VQ11H+DCW6dTxruIaAq1u6sMEiETto+O6lHkfIlvCg
	M/XTl45n9B8Y7Sn4ZZqHmXWzEgLLKofhBGRgZcKuH
X-Received: by 2002:a17:90b:1c02:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b86f857ca4mr2337923a91.62.1796803368094;
        Wed, 09 Dec 2026 00:02:48 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8733fc8b9sm1225639a91.2.2026.12.09.00.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:02:47 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>,
	soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
Date: Wed,  9 Dec 2026 15:02:41 +0700
Message-ID: <20261209080241.628879-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axFXhmo9SIPVT_F0@arm.com>
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h> <axFXhmo9SIPVT_F0@arm.com>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> I agree. Before this commit, HAVE_SHARED_GPIOS was already selected by
> ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
> likely in most distro kernels). So I'd expect the BeagleY-AI to hit the
> same problem with a 7.3 defconfig kernel.

That is true of defconfig, but not of kernels built without ARCH_QCOM
and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
BeagleY-AI, and a 7.4 one does not. For those kernels this is a
regression in 7.4.

Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
with the basic approach; 2/2 does what Johan suggested, dropping
generic_subclass so that the driver's probe can defer before the
device is configured; Sashiko found no issues; I have been running it
for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 has
not been reviewed by a USB developer, and USB is not my area of
expertise.

Bartosz and Catalin would rather not revert, Arnd has not commented,
and Greg offered, as a fallback, to take the onboard_usb_dev fix for
-final. But nothing is queued yet, neither the revert nor the fix.
Thorsten, could you help get a decision?

[1] https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/

James
