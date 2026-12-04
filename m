Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796372442;
	b=nX1oSDAKtz399clSMXlnJYvH2pmKfhRP2j3fq/CjWD7YodylqaDTHltnvBdCESc8dihW
	 URM7GRudF+f3qWlhBjpUCdT+XX5QKatW04bBxjLhd3x7hiL0hPYjpFMuFpnwU08QYtkMc
	 mUBOy/Eq36SgDao7b5oiluhr4lC4e+czG6nyGs8ebgj7rIuJ0w0af524P5nACWC1fsrl5
	 m7L/nYxpDSv6uLTpbWh5VW7TMiWbr6IFtj28iownSFESUbXB8H5Yid7jn0eYP5X+mz9vM
	 2lp1npVlYfq2u+JDi5PyDY4lFsMseb93VHHjgkaSuC7UTpKTd19os2E84bvPdCb+pSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372442;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:From:Subject:
	 Reply-To:To:Cc:Content-Language:Autocrypt:Organization:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q3CvazDQlm+MoR5EaNpn62UNgSVt7XTEwJyjShv7gLM=;
	b=e6/izTWSS0ok8cLSdUL32dxxBqlyxdmdrPGtRG69NNRXy2QguP20TxCDx8RAAfs1mCYu
	 qsx/LYOsS5csqjFzTgmsTDrra4r53taRfNdAPQPEFonVN5WQjZ3+RG36NmWsLAxWnQfpw
	 6JNnlMOig3c+enPM3JOMyUxV6GR8gfrLg1WxkmGk4dxdoTWmnz4Y6wqnCFsvwsVcPcjcU
	 tyzMgKtiERP8MIQ77fadVzFY6qgv4P/4Btlr09uJVJRsmED6AdSu+5Azz7NnwNQl+27SI
	 VkL9ouQAKxNNvkM8ILDFoM4+1R/un3lh9q8/zzlucLvLMcxY6cr2UNysc7IRSsImdcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WPp2Tdkw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A46606A32C
	for <soc@lists.linux.dev>; Fri,  4 Dec 2026 08:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WPp2Tdkw
Received: by smtp.kernel.org (Postfix)
	id DA35B1F00933; Fri,  4 Dec 2026 08:20:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796372441;
	b=POvWgQlMVZDedqwlX3BkoFQlwHeFlZKEKt7UsMp97od2t/k8qK7I8BYMpZj6RgwxCtDd
	 ANKpMd2Y72L8wmk/GWSPyqUy/6Iexx4gQJ6o71x8AbCEACLGNq4WqIevNKs+tj5+u++Hz
	 x5VridWdklCmG+2J41WThPjuhi3Cjk8tOyoba7vB0ZAjZ+Ec04CBApxAKz2ism8Y9kA77
	 hvuPWSg3nNkEGggMGF0ve0rOugXS7dSxnpitB++oD1AlhyBe/e7dXQwtxMXktMp8EPVuo
	 R9cVPH/DcT7SYMP2N6E0tFCp45a6MagQgsoX3KG/gp+kwRoGr+OJpyX/EA79N/uOEbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796372441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:Reply-To:To:Cc:Content-Language:
	 Autocrypt:Organization:Content-Type:Content-Transfer-Encoding;
	bh=Q3CvazDQlm+MoR5EaNpn62UNgSVt7XTEwJyjShv7gLM=;
	b=rPPb+pCzQQE1xSAhl/Lq8jkpIjZAVRe+ogI7K2jUJUH5+/t0UhHt5rSdtvQzLfk2H5aX
	 jCgcpf0bUhMThNlglECgZR7S2NFVAdJ2a0yjSG6p0g5eOSVihKjl97i9VJEogzZt69RWF
	 3OgQt57NuOdPy6tgHqadSITagCCo8puPhCi/Ft/xRg3XkNDdRLwu+8Lq7abiZPNjccCYy
	 0ZM3+5rM7kWn+wQqHzg8HXoByhFWRiWmgurgNoGMr8pmuSbOflSQCR3VFoyCSvKG8mUzi
	 DiU6Tt/ATRsMhuEYgf70Q0p7q46UBinRZwDWdioyosJlAyhp5G5m+loopk3o/yOTAFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WPp2Tdkw;
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B5801F00897
	for <soc@kernel.org>; Fri,  4 Dec 2026 08:20:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WPp2Tdkw
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 3B5801F00897
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=linaro.org
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so4012805e9.2
        for <soc@kernel.org>; Fri, 04 Dec 2026 00:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796372440; x=1796977240; darn=kernel.org;
        h=content-transfer-encoding:content-type:organization:autocrypt
         :content-language:cc:to:reply-to:subject:from:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q3CvazDQlm+MoR5EaNpn62UNgSVt7XTEwJyjShv7gLM=;
        b=WPp2Tdkw8UpCAfl3TnThGVCskFmF20RvF/C//ELZjztL6n6SAnDbZwm6Aj9ELTHUR0
         /4JQAYwN1teOvtnHtjPLXgLfcOTvMzfRNl+89j7/mpQ7a+ZSvU/IJXlmkX9OW8BNEKtG
         rcU1lKTBDYcZZk40mJpSUGLeeIcWWCgYeuxBBcUi3H1sSibQJOHCJstKYm707aOtnFHR
         0HBwRGrWSpBNrtoL8r5YrJIxpQfUp9fwkMPOfG/sC3G8VDTx4U9NBHW+i2truS7POWhp
         yigyLK2kVzeNxGBWl0CFAGMKygi1HMwj0wNxCISoSj5O3ketWOGNDPVOus2AzZyR7idF
         Uo/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372440; x=1796977240;
        h=content-transfer-encoding:content-type:organization:autocrypt
         :content-language:cc:to:reply-to:subject:from:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q3CvazDQlm+MoR5EaNpn62UNgSVt7XTEwJyjShv7gLM=;
        b=dcfmNNvNqrnW+ChdNZJKEFKP91pRJxGa6awXzhn9YLMSR+nAm94fahdbVyR7tcVR7N
         9NH4oNIU4kl34zf1AAW6hWb03NvTaF6dweeb8c4IpBcR0v1vMxwjLOdQvzHEmp+rzI2g
         RL0natvFQDBmanDcXS0tHz9c1c/3Pfvl/wBXB4aKzDRgAoKaZFP82oZWN4NffMOANjrS
         vMxVJWQZM8vVhDSD4BftKkX/9NWKK1A9twrT8r4O4k2E94SelJKodIE/qs0GUV+bY/i4
         N07T6CsGUd36w+C9JpnOQ8tdEmhGP4/hfvj8WBx18n/w95UH0AUWfYQSAgfHQ66ZwViY
         WqhQ==
X-Gm-Message-State: APuU4Z9avzYf7E+EG8aKe6U+TGY8WASaJy3o6SYAz5cMJIywqJERkRFk
	Qo+O8hUqecN9gPuvgGdrySPO4OtI9oDTKCgahOEwk4ffFLOudJ3jLNuALBM7rxuM08Rfiu7VpS8
	jYPKR
X-Gm-Gg: AZFdTZf5LjRNuh9UaU/PvlhlQnaggUi/KBshQWodp5ZBUsd513gwsCrj0YpDgtTjIzP
	HxfpMyQd4QYh+fYhKGTR7wm4rFWsaOQpCatbT5A3V0zHCMT6TgBNw1snPxdygVdvbHw8sV0bImj
	7hbxx16vdE+F7Z1CCf7PaqZLqRyehpoqMmFzYjjw3M0zs1sqaKPzNU2uBctBDdTzhdgeeTpQXz2
	wGcluh1r7EBf973vNccGhlJ3e4+HX8iM0RLrloQtryKS+ILZrfVMl/dYmbDHcg6xlnNFO9dmPAc
	54lymzpBgJ4tO0joUD/cLXFoQDj5XqUVq4Tv+giIqL0ceoLs7dOqafM+ad0hHHjmXHnjUDoRX25
	kcf5JmPI5j/BwLckTokz+U/E0jwVinaGJSACRc+KMZdGINQydmYGN/ICMR2Nhipl3AXFGj3MalD
	b6dgXZPSNBDF1lmj1h3rWko4kc/BtMvdSKNxx3VlocCwtnExC9rvyueasU6l18ajkUw/Z3k+FTj
	OivMQPD3RjjLQLRhkrAj9QsJAyB2Cz5bce3QOLiBlGM/Jtg/2Rlk4YACY6z0JBee5Jef/MUQPhk
	ObHcKSa4o0gLcUUa3PQN9PjPxERkpTSzpYLk0bv747+v0zrfbOZkRP6bcnQW7mO/Chjpf2IYb6F
	0UjdkmNE=
X-Received: by 2002:a05:600c:3ac5:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bbeb8fa34dmr18609845e9.29.1796372439459;
        Fri, 04 Dec 2026 00:20:39 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:493e:6a41:27d9:9f19? ([2a01:e0a:106d:1080:493e:6a41:27d9:9f19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6fb7casm21874845e9.4.2026.12.04.00.20.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:20:39 -0800 (PST)
Message-ID: <beb42add-31de-4391-8a3c-572576942979@linaro.org>
Date: Fri, 4 Dec 2026 09:20:38 +0100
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
Subject: [GIT PULL] Amlogic drivers updates for v7.5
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

Here's drivers updates for Amlogic SoCs for v7.5, single fix for clk-measure
and support loading the video decoder firmware via the secure monitor for the
upcoming stateless video decoder driver.

Thanks,
Neil

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

   https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git tags/amlogic-drivers-for-v7.5

for you to fetch changes up to e2165b989db0ec9077201870610b7e15cba74f8d:

   soc: amlogic: clk-measure: Fix AXG HIFI PLL name (2026-12-03 20:40:47 +0100)

----------------------------------------------------------------
Amlogic Drivers for v7.5:
- secure-monitor: add video firmware loading for the new stateless video driver
- clk-measure: Fix AXG HIFI PLL name

----------------------------------------------------------------
Jian Hu (1):
       soc: amlogic: clk-measure: Fix AXG HIFI PLL name

Zhentao Guo (2):
       firmware: meson: sm: video firmware loading via secure monitor
       firmware: meson: sm: Add video firmware loading SMC call

  drivers/firmware/meson/meson_sm.c       | 1 +
  drivers/soc/amlogic/meson-clk-measure.c | 2 +-
  include/linux/firmware/meson/meson_sm.h | 1 +
  3 files changed, 3 insertions(+), 1 deletion(-)
