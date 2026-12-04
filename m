Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796372510;
	b=AoKCAkXYulmnzS9ps7sh7g+esyVJNC+hXOQUPZqnxEmnNuWN2WDea9oFi09ZN9R/MFIa
	 3yhZ12JSEY5eAw39trMZXYRGJqZhHFqD9S9+KTLugv65RcqHqRGuqEY1inJITJJTCbscP
	 e8dr0fY0674Lu0ZJj+YkylqQPCWYgsR6JiRIUepjd5Qqvw7nNmVVcc2e/fjAEBh+ylfHW
	 qdJcpaTg458CyWQqsSvPZ/q+5ZFd1h9a6SVe2P6jQU6bTdT4G1hRBZaW9SNNwdSAbh0jr
	 9j7H/pEHnn83u7sXLZnZ3x0UhtgJPu4S/XYXLEQeYRHJ5EI4azxalQC7q0wmcZsgksg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372510;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:From:Subject:
	 Reply-To:To:Cc:Content-Language:Autocrypt:Organization:Content-Type:
	 Content-Transfer-Encoding;
	bh=FhmGyyFv0iS+yz1WaMjQF8NsRLyuVtS6XlXEPFoYhDs=;
	b=X5KmCdJ/VmY/jWriqibyl2luOzNLoa6LmkHjAyi3gJTbsHwL9SWbrkbAowH6C1yV5M7V
	 3MEC9fV9c9DXc295RWrITLpQXq7Kt0csiU5uWwWqv9pRlgrwDY6PvmWFhYQmAE2t5OOJm
	 DQVU9hg0Ce/KdeX/V241B2C2MSMzpedIzDnZu1u+qvMj0YTekyj+FwhcVLbQLcvt9WHxJ
	 jng+ewkBKdw7V2N884v9i3G6b7SvYQJnkxLcvLOObXBMABI1Y4VUJKIj7JmcQkrhp/da6
	 STO55LgNxG4N6B6h0gjlxM1GWYN2DWUXEbxgkqZbTltN4RiaBXKw4l8ffb7PCnJYoZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GCUvBfIn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EF9606A335
	for <soc@lists.linux.dev>; Fri,  4 Dec 2026 08:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GCUvBfIn
Received: by smtp.kernel.org (Postfix)
	id 5415E1F000CE; Fri,  4 Dec 2026 08:21:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796372510;
	b=cpTc1jvnwzfNVJ9AYimbcgpyFD2x7kLvUXz8NJEj0sjKi8mQWL/BSSEhWXaLEBEBatar
	 +jx6x1NFfSUwXUWeKgTG9XmryTM+VJb5Xi08Vnua3IfETF8f7q+RpLJPksUlJXKDuVjKW
	 M4O53cOXxBVcuBow6bRxLgcsi0CIISPuJKuiJhZMR2zYr14mibLZSfP2B+H9wpIKytYcr
	 zZF7/awgag4c8GaIjiqdlpWfwexna72/ka8EJdh8AYT+viloty9WDYDODvdbgr58lpgOE
	 X6xSCJjjV44Q8onXPkD2xUt0WzSp0KUpg6CE7Qiiqds2uLDWSm9S4zrn8hf9ipjHSOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796372510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:Reply-To:To:Cc:Content-Language:
	 Autocrypt:Organization:Content-Type:Content-Transfer-Encoding;
	bh=FhmGyyFv0iS+yz1WaMjQF8NsRLyuVtS6XlXEPFoYhDs=;
	b=j2FuqED+mDfoKV52140izUCm5H9JJvHZp3XH4Cz8mStzjJz6wQ0niDOk1XouBZ0EihmL
	 HoFtcpQcwDMzHi5Lp4+F+T3K88QIOCjAxO/pWDupoYRcMqLEWhxndLzOHOuMTXTd8Q6G8
	 IOGc7OhspRQcppyrqfduE2oxfWMpJOQ9xnKbTuy+fJhtmEEg2M+7vpME5kNtOd67m7gNP
	 /NBicywoM1zz/hxlZyF8CS7gfNyVV4hv7vMirds17KVhZE0rX8jfxvjQJo/MKnLryRZoj
	 sGSfLKd+t7C3LMhT7kSLsqKG+49KQTFTHh/Yy2dICtk5o0K2W5D1PDLAfgWWqwtOmvA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GCUvBfIn;
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8A5401F000C2
	for <soc@kernel.org>; Fri,  4 Dec 2026 08:21:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GCUvBfIn
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 8A5401F000C2
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=linaro.org
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so528164f8f.3
        for <soc@kernel.org>; Fri, 04 Dec 2026 00:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796372507; x=1796977307; darn=kernel.org;
        h=content-transfer-encoding:content-type:organization:autocrypt
         :content-language:cc:to:reply-to:subject:from:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FhmGyyFv0iS+yz1WaMjQF8NsRLyuVtS6XlXEPFoYhDs=;
        b=GCUvBfInIgOPWXlyVB5XvX7WteqGU9kX8uBydVXd12UIw4xfwSo3PYTAwfG+jXvU03
         AGibMTg2/whWgYq/xP/nFD1BNFC3tsqebov4cwX27M1iZjobOKXymyKMHDCGInSwfqW6
         AD6suyaRAH59OpFFKnEiYYH4WdzG572Z+jiZYN3K3DzoNx1X8sJHd1P16ejQZOOheI4m
         ed6MqrA8KBCmuY7Po9sPQiQLj6Zqclblf9O+s4CSu7pUIorfnE19lDqZEh8LmAoVhMbB
         ZcgK2RxQVmMrkxdcPymea8HSLpWztnDceFsYCNhfei2DFFRBYo6NR33eTZLNd+m6ejjC
         A82Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372507; x=1796977307;
        h=content-transfer-encoding:content-type:organization:autocrypt
         :content-language:cc:to:reply-to:subject:from:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FhmGyyFv0iS+yz1WaMjQF8NsRLyuVtS6XlXEPFoYhDs=;
        b=XwyGiCkyVkY/Zj3oYaoWBqgVY4vZwDVY2psod8niy/NOiPp2oQuzuBXxdhhpPp/DPn
         AVTCHLNvp3xFd0lKaJ0Lr/iIUp3ax6YxOZDcWtrek65bFExRuGtSiEeJVcDpRnrhLh6H
         dVZcTdIrQgjtUiqa//6+g1b2vbtsQWKP9wQy1XtUg39/dhQb2M9casY4V+TRpuoWGOnO
         UzLVUfIIlSYUGiBGLjF5ye0GlOmkNAfLHYnfQhLiVSUHfu2GuRRMtAo2A2THL3iiEDha
         m82Qt9p48l7zgK9L4WpzK9nx7v2s/7U5Q/8fwEIbkhkYYGOxIzdvehwsd0Jou/huzNEc
         z14Q==
X-Gm-Message-State: APuU4Z+hNQgfpqAtkFPov1Tj2yFyNpHR4OpbiEL46QPwPR6z1/9Kq9Zr
	PDh5QCH34hhxpU451cDAI6ZH1sFTzI7m09rqvf4gcVXO3zTnDpKzkXcb507XkEZx4Sq4NizhGlt
	fNa+5
X-Gm-Gg: AZFdTZecW7QBtZcB0LR2gluqH136ucljJhFG+bgRz0s9SES0DkMCzEVSyEI5taLJ4qM
	7KO7Hn+hVx4cooACpt78SWzTAbuNIRDOzqPZ1fulo+CDjy/I8uAZTkFhNv7tlAo7p0ZQtDRBvC3
	NmB4cpSqjzrKe0ekMmDhVbIrZZ6Jq1Dxlq5sWvCUEkHuBAwxUMF0e1wg+QdZod3AkhtuA4Aqskq
	IfOoJx6ebnXieEGrMVJWEcsb6Cot/x2t912s4gk6RQncqN942VEk7TP5gtsxZeF8TxscwPgbir9
	H0cY7x6P9DYyBJ4Nui3f7LQbqFwtagWz0z8cuP5rSV54p2jWfTlh1mvQDCMEtZQhmrWQV2Jk5pI
	8/4Re9B9XNkBuDuEhi481Y+7WpfSEZOQgMtyDiGq14fgTFJ5Jsb6mnIbD7zu/Mq9o5q+Upudekf
	JV9aNNXYSZosgnkfv8nL3hEv+qg5TcNV9eyysZdtyQ6qPLv0nysA6zyeD2CZhU3+yUxSsPHPjyx
	dl3ZgpdJwUBEsP2Zcyvpz+Vs3TJf1X98M6DYcTIG4xtD29teVuzNhc7XZmIWi8u+qlh4PDe7qTI
	mERjPRDqGo97sJPxO5hB1EbtlLJVHJcRUgMz8Ei9Bl0Eb76TnIZ+1vs/OV3+5K667k5WNohqhaa
	A8MRgNRyh
X-Received: by 2002:a05:6000:26cb:b0:4ce:31be:15d with SMTP id ffacd0b85a97d-4d1e8db7990mr2613290f8f.11.1796372506855;
        Fri, 04 Dec 2026 00:21:46 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:493e:6a41:27d9:9f19? ([2a01:e0a:106d:1080:493e:6a41:27d9:9f19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d87sm3704878f8f.40.2026.12.04.00.21.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:21:46 -0800 (PST)
Message-ID: <c2f3d02f-a10c-4fd9-8045-0a559a2d4c4f@linaro.org>
Date: Fri, 4 Dec 2026 09:21:46 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [GIT PULL] amlogic ARM DT updates for v7.5
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
To: soc@kernel.org, arm@kernel.org
Cc: linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

Here's a single Amlogic ARM DT changes for v7.5, adding the proper compatible
for the dwmac IP present in the meson8m2 SoC.

Thanks,
Neil

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

   https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git tags/amlogic-arm-dt-for-v7.5

for you to fetch changes up to 88da0c14921c8def2775d5238ecaa5934e603da0:

   arm: dts: meson8m2: add dwmac 3.70a compatible (2026-11-03 10:18:18 +0100)

----------------------------------------------------------------
Amlogic ARM DT for v7.5:
- meson8m2: add dwmac 3.70a compatible

----------------------------------------------------------------
Martin Blumenstingl (1):
       arm: dts: meson8m2: add dwmac 3.70a compatible

  arch/arm/boot/dts/amlogic/meson8m2.dtsi | 2 +-
  1 file changed, 1 insertion(+), 1 deletion(-)
