Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796372719;
	b=eJ86kWjwai648+V2Gg80FycTbBnYmLHSjp6Gc+1Y180qG/L/Un5eIYjjh4fGkiKQmjw1
	 yjmBR7saHQnhf30ClzSn7t0VuF6ir5xlaYDiN1/LpCwssKDWdeLSbZdCLYukCpZbH1mu+
	 fzomWcZervJVLMHTClUfN+zNIgCyCeOF5cqIjAwCEAe2G5FOzpPx1ehUdLeBvpT1Bv0iu
	 CplIOADQiYKH+g1AW2B1biOurGwW+mrmLSI64U3ziteSyoD+0i7R04SjCBFdilA2cYb2D
	 qsjovpGFK+E22yEiaHlpsMLq/uoZrqa0FAGArNGREKw2Lq/mkk19NDlmNCRkufw25rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372719;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:From:Subject:
	 Reply-To:To:Cc:Content-Language:Autocrypt:Organization:Content-Type:
	 Content-Transfer-Encoding;
	bh=iqPViZul3wP6kCX2CtAOlYYN/4tHhKb8qucM9nzowtA=;
	b=iovA2fT2Z4Xciyp7TvNmLj8JEeG1oMVKnCf8/01XdSzL7zLzKaBd7DTAmZVWa9ELW/hF
	 X+qhhttvZP/Oz+KRp1wbMVP84Dt4Jby/hv3ClOk5MI9md1Ax0XTT4v71gNSkQql8NmmJD
	 Ha+irl5Ub9mU7a5D6DDI/1OH4NbKZgaQKybGaVzf5Zmj2MHuJ+1q5Oh1FyBFDhxHLIbkW
	 jFPOao0/3DFkiGYwsPq9oyKZwDXOESmOVV0dVm9Q+jsyJKKIKJM4/JhuvK/+i2uTSRk3b
	 f16oU06wrwITklPa4VPI0HaYk2Nd+4symYE0hkUGyuYa5mfSyon3XHXi7adpA4t5YZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o2767SvW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78286606A32C
	for <soc@lists.linux.dev>; Fri,  4 Dec 2026 08:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o2767SvW
Received: by smtp.kernel.org (Postfix)
	id 3A17C1F00897; Fri,  4 Dec 2026 08:25:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796372719;
	b=Q559JF5gQN9oIrhX2GoNIrrhkrM5LG7kI2Epb4oEVOM586BiyfySZZhY7ZKKVcYB/cyk
	 XJu2qozxvMy0rXvi1SgvWoVRF/UvXWL2RHHyuo+ibfmR1hoWuQuheLN4K+wLKsj1VwLCD
	 bFmrvPEmMquLMeDkDfhXz5fymFASC8//T1m/VQ6Dx0F0j0L6BSYlOGhHD3FHbV8SEHXMc
	 walqGUyRQT4JOtppb5OgK/0GCP4WPi9Cdi51M60cuZlUMeEkg3Y7KIWNXKl5h5IdpWJ18
	 DDQVkpg1KT8y295l5ImcCuGXm6IRROlSXjWqeOZuGY8YriMb+iWj5PEZO6c0UFd9Png==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796372719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:Reply-To:To:Cc:Content-Language:
	 Autocrypt:Organization:Content-Type:Content-Transfer-Encoding;
	bh=iqPViZul3wP6kCX2CtAOlYYN/4tHhKb8qucM9nzowtA=;
	b=VsgR0+S5AGJmqKbAulIImdRGAnnTUAMz4g5Eib9JaS8pUcfGpqYJ0jEeF3Ukyqmpiqz7
	 Y/BDmdlc+u6ssgy4lO9HpQKKjvcuZ+zWLxlTsFpExuQ37EMQS4Jk68DCbzb5dUcWQKZdO
	 Z6fPZaizrWpTyZiFeRCg4k6sBQMgHYY2mIfYk/OXIY6zABgZVglvRI5IAXH5fFidUcVSp
	 J/jtJJlHJFivQtI1g/nOkRBCDReu8Uz5Z1PKU5ke172JuRz89WjfGNp2k/IwV0FqY8d1q
	 OcMqwoCX9DcQ/GcX5wUZXqOAfQhzxnPfg0f6PlzXsWy79eBoFW4IrWhXiN6azAq1anw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o2767SvW;
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 633501F00933
	for <soc@kernel.org>; Fri,  4 Dec 2026 08:25:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o2767SvW
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 633501F00933
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=linaro.org
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo424417f8f.0
        for <soc@kernel.org>; Fri, 04 Dec 2026 00:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796372717; x=1796977517; darn=kernel.org;
        h=content-transfer-encoding:content-type:organization:autocrypt
         :content-language:cc:to:reply-to:subject:from:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iqPViZul3wP6kCX2CtAOlYYN/4tHhKb8qucM9nzowtA=;
        b=o2767SvWtjLhhFz+AroKs8GrUmsWAeBQBBrsvI0bBXntCYOm8NEV0uu941pykUl7zS
         lXmGDq2qCVp7EU/iPni11A0lDmRXT+Wg2xE6y3KCQXPf4J1Q2AhVUYJyNExrTg7tHCxX
         WhHhoLEDWAS0OAe29O9tr9hTUtkY24vLY0QStPGMUY2blr7HT75XuEsRTIdBcQjGIfNv
         W1Vd5O8eBlVh8DYCMiHbC1grrx3Xs5ZRTHum1X3WVTAkSlCglV2FS4wabJnBqYpArqUe
         37e9Yn+tCj5QHdqqV3nO/Tv7UrEM6Yn+4Xvt43TfgTkenvWEcDAytb7b9oBXVxQVvbvv
         F1OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372717; x=1796977517;
        h=content-transfer-encoding:content-type:organization:autocrypt
         :content-language:cc:to:reply-to:subject:from:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iqPViZul3wP6kCX2CtAOlYYN/4tHhKb8qucM9nzowtA=;
        b=sQl33Zfw9niQqBn1qDU+2pMo0NVFS1jLXzG2ghBgG85BwG7bHO+PM+dKkKoX9oHYXI
         MLlwi6TP9X010DXBjQMQSqdnurTIn4DuXwQgvTNTYOq1+AFh7oSR+RQqWYhSXNAMLxmn
         n/n9gsdIjCYn2dmppcpO0vfc3Yf5TtKqw50hfhoxjOnpzeN4H28kzEprJ8WPLmCKoMxt
         X+gLrbH0h91kqbUgepSEL8dyeE3P2Ch1P+Eo2jQ90uv3yZKCcQ3lf9ztl9nm5XTcIbiv
         6tCdmbo32yBasxU/+Q+VKpYmc//pTiVVnMCAKf2zIozabrMawKLo4REWSaLxlvj62Y6m
         M1IA==
X-Gm-Message-State: APuU4Z8OdrCsGXBh3vlC+zdS64OsQybUz6DlfwuEV1wQXRY2aIimMhYM
	MgfNGRgYGnexGRlfSu8rg5Is4vTZ7bopLkT0EK2mdBaV5wKnRsUyk3iHMVTwz4gBnPutuTVKR2F
	FIF5s
X-Gm-Gg: AZFdTZcx+jhlfKG5bEOgISskahwoh4579cM/en0ffjpfevPLArJPnXnckhDTTXXEQae
	5Unvzb1Kxf1k8uX+tfQKFaQwTtCLvO2nmwlBK3uMbLKPba5qkYNhTrLt/bAFxikUXUFfCd8Nl8H
	cgz56cVvc0NTcW5w5OehY224o1d/FgJvQvPvEWMiMItf6hkDqQQ6moIHnQ9jjkIFPHfoK4gP5Md
	oDh4pTn2i0XOte9zwvXMjf2yyILs8STUWtsSP4dhnryRey89XqnYzrKlj+f58C5VuNJ6E2b3OHT
	RUmSKdERykX9gOge3jKY4Hnd2i9ObZagWB+Zzy5UoFttPlF69cxCgb4LrjaQcEDi/e66B1F+P6x
	/8bbZP1jtwyPG7M6QEdzVMSH28dwglAfyVCGPXeQkwty+PFJYJ0eiwP2cHPWogTL+22Rm7yADgc
	IYVqtKpRfNxkUBduKexCoASPyOzNIsOp6k/x4NCynLAEKZGDMKRTGwF+forU8JCMbdb2u90ZxIN
	ABLImf/iYq4pkybp5IQ3BuZadRMZkGs2s5qT36+MA873XzygplCSFSAfepQnHZq9B9lE9ISOR0f
	w69BXG26n8taokhRtC3Dg0QmIAbz4SkZcu4qUaAzXNSr4LO/MdWazxd9eCQol4kCEPSOIqX1G4P
	b5ZDF5Kc=
X-Received: by 2002:a5d:428e:0:b0:48c:585b:8825 with SMTP id ffacd0b85a97d-4d1ead4f9a2mr2154477f8f.18.1796372716579;
        Fri, 04 Dec 2026 00:25:16 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:493e:6a41:27d9:9f19? ([2a01:e0a:106d:1080:493e:6a41:27d9:9f19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e021sm3716408f8f.50.2026.12.04.00.25.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:25:16 -0800 (PST)
Message-ID: <f4f3f78c-dadc-45e2-933f-061d5c21b17b@linaro.org>
Date: Fri, 4 Dec 2026 09:25:15 +0100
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
Subject: [GIT PULL] amlogic ARM64 DT updates for v7.5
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

Here's the Amlogic ARM64 DT changes for v7.5, supporting 2 new boards: Khadas VIM 5
& Xiaomi Mi Box 4, fixing ranges to periphs pinctrl node, adding cooling support for
the Khadas VIM4, adding RTC and fan tachometer to the Odroid HC4, and properly getting
the Ethernet MAC from eFUSe and fix the LEF properties for the Odroid C2.

Thanks,
Neil

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

   https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git tags/amlogic-arm64-dt-for-v7.5

for you to fetch changes up to 49db8ad2807a09ca535c26eaac1b4dfe13b8db9f:

   arm64: dts: amlogic: meson-sm1-odroid-hc4: wire the RTC alarm interrupt (2026-12-01 09:20:09 +0100)

----------------------------------------------------------------
Amlogic ARM64 DT for v7.5:
- New Board:
   - Xiaomi Mi Box 4
   - Khadas VIM 5
- Add ranges to periphs pinctrl node on s4/gxl/gxbb/g12/axg/a1/t7/a4/a9
- Fix pinctrl node for a4
- odroid-hc4: wire the RTC alarm interrupt
- odroid-hc4: add the fan tachometer
- khadas-vim4: Add fan cooling, thermal zones and cooling cells to cpus
- odroidc2: use color and function for the status LED & read Ethernet MAC from eFuse

----------------------------------------------------------------
Fil Dunsky (2):
       arm64: dts: meson-gxbb-odroidc2: read the Ethernet MAC address from eFuse
       arm64: dts: meson-gxbb-odroidc2: use color and function for the status LED

Igor Velkov (2):
       arm64: dts: amlogic: meson-sm1-odroid-hc4: add the fan tachometer
       arm64: dts: amlogic: meson-sm1-odroid-hc4: wire the RTC alarm interrupt

Nick Xie (2):
       dt-bindings: arm: amlogic: Add Khadas VIM 5
       arm64: dts: amlogic-a9-a311y3-khadas-vim-5: add initial device tree

Ronald Claveau (11):
       arm64: dts: amlogic: t7: Add cooling cells to all CPUs
       arm64: dts: amlogic: t7: Add thermal sensor nodes
       arm64: dts: amlogic: t7: Add thermal zones
       arm64: dts: amlogic: t7: khadas-vim4: Add fan cooling to thermal zones
       arm64: dts: amlogic: t7: Add ranges to periphs pinctrl node
       arm64: dts: amlogic: a1: Add ranges to periphs pinctrl node
       arm64: dts: amlogic: axg: Add ranges to periphs pinctrl node
       arm64: dts: amlogic: g12: Add ranges to periphs pinctrl node
       arm64: dts: amlogic: gxbb: Add ranges to periphs pinctrl node
       arm64: dts: amlogic: gxl: Add ranges to periphs pinctrl node
       arm64: dts: amlogic: s4: Add ranges to periphs pinctrl node

Xianwei Zhao (2):
       arm64: dts: amlogic: a9: Add power domain controller node
       arm64: dts: amlogic: a4: fix pinctrl node

YuChia-Kan (2):
       dt-bindings: arm: amlogic: add Xiaomi Mi Box 4
       arm64: dts: amlogic: add Xiaomi Mi Box 4 support

  Documentation/devicetree/bindings/arm/amlogic.yaml |   2 +
  arch/arm64/boot/dts/amlogic/Makefile               |   2 +
  arch/arm64/boot/dts/amlogic/amlogic-a4.dtsi        |   4 +-
  .../dts/amlogic/amlogic-a9-a311y3-khadas-vim-5.dts |  42 +++
  arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi        |  10 +
  .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 102 +++++++
  arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi        | 255 +++++++++++++++-
  arch/arm64/boot/dts/amlogic/meson-a1.dtsi          |   2 +-
  arch/arm64/boot/dts/amlogic/meson-axg.dtsi         |   5 +-
  arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi  |   6 +-
  .../arm64/boot/dts/amlogic/meson-gxbb-odroidc2.dts |  11 +-
  arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi        |   5 +-
  arch/arm64/boot/dts/amlogic/meson-gxl.dtsi         |   5 +-
  .../dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts | 333 +++++++++++++++++++++
  arch/arm64/boot/dts/amlogic/meson-s4.dtsi          |   2 +-
  .../boot/dts/amlogic/meson-sm1-odroid-hc4.dts      |  17 ++
  16 files changed, 787 insertions(+), 16 deletions(-)
  create mode 100644 arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-khadas-vim-5.dts
  create mode 100644 arch/arm64/boot/dts/amlogic/meson-gxlx-s905l-xiaomi-mibox4.dts
