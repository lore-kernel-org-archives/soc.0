Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904409;
	b=TYCe4EO+twDS5dLyA3LB94CM7tIMKoDtjnvVq1V6wezj5lnFfLBpsYJWJ/FUZJoQjbux
	 fC8B4RTER8whiIurhO0SnYj/HaedT+4+RRGzPb+9y04NLfaaLVCMFFWGDa6wmgFxEkObQ
	 CM5A4TLfmo9ROLwuhjcOUTxyO3HJPYNPmiiwOHYrPuzjEQkMUdYv77W2A1tVVG90QrGN9
	 kN38Xj4RcvaKqtS7vBhCk3LcRXKe+ztKXVPrtLs67AQatiKn6x0VPwzj8kFqWkhVp+kCO
	 lN99j+ow2kIWBWj7rbzi4tttXmV60d+1HFQPIhBRyrz+uYJaz+5AzvssFYhxrtH0LTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pMEM0b83D84is3dEJ42ct7u/kWyzXfwN/Ip/BBtFQXw=;
	b=421L52zIsXR/7Fg05th24QbVwsdHM5s8pFTWS6if924SPQUb8N42MtKwnaoWKQn6E2/v
	 GSHzWOxuvsKtEykf1a5K3OTJyexlzp0KAdoR6zvRvflA1svmflGcP5M2K87vu5Rl/Mg2u
	 ry62FRL6wY5aMMsmyOSypFTQOUO/vRqol19TCQphgwMZAG/2TjRtQYScC6cA8MKhCn3Hn
	 rtX0WMeqqF3y1sQtraCLk/grkId0jdVR2vo3waCI+f1Vi420Soi3bdi0ULQSzHjhQ4Eux
	 KK84hdt8rxaLPECkgrvcsyG1ZKN9py7QLRXzgjg1X/5A8UBNXH31XKy8+aqbCQJYswQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwF122je;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF70606A329
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 12:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CF70606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwF122je
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so468525b3a.0
        for <soc@lists.linux.dev>; Thu, 10 Dec 2026 04:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904408; x=1797509208; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pMEM0b83D84is3dEJ42ct7u/kWyzXfwN/Ip/BBtFQXw=;
        b=IwF122jeIzy7UYFJkymnL3j/OO0+9hTu0JmG/3AUKZDOe9nNHYQ6fPxailztHBysuB
         tT7HqEdhr6ReXaLdWtbLmOofNweV0rjhSDR3DB3F8JGKRpf18L1VbZsrBMLa4CaHnwIm
         IDseQmg2OQvhlEBPa/kgllbOcBHYyvLqwgOhyK18L1LVXOettRmBecm0+b47iA17bRIs
         3GWRQXinifITnmnM2/95B7F8WNOIIZPlTtTUMYN0FyBHicPhYoQ0qVDjCdbIdv8ON/J9
         uKJQWRJw/1JKJlORHViDDkCnbhx0Tl5JgPIDzUhQFs7i+ZQSYVP9HpY7B3c7n/2cl05h
         PeKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904408; x=1797509208;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pMEM0b83D84is3dEJ42ct7u/kWyzXfwN/Ip/BBtFQXw=;
        b=Uu4/jN7dSV4at8nINNBqgwgEsj+zCqEQ2vllBThrMm5KMNCKDZfSwdZAWg+iLkyDH/
         Iu2IbVu24IowVfM38cMAzBCMFO54rHdlDdz/WYVN6TZCuL/y1ByskMKPRt6ztm9cX060
         iYvWaWMGaUekPIzv9WS30KbPsvJzUpIifONvjq4eIK0dN+hUA6fXhdvtr3WlPttN5r5Q
         vtuGjOLypJgyDO/q1vi2RjGhXEpHIpfujLOrhBR5gvQaHnzjkjmZQCWt3oTRh4pDGQiF
         IssrJ/0TabHJL9ngpFHpb9Xfxzh7BS0tk3H/vmliakV+2fAteQWZnNMaIP2gEzjp1hkx
         0tgw==
X-Forwarded-Encrypted: i=1; AL+hErFiPghz+Z6ct5iX/E7kBDjNz3Nsz43NfMV33vxTTGl8sWgJv/R8e3Yad3bH136jTZHLNbQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uGuo38ael4Q90Ra+T+6Z8/p1Q2c6JOsWphhLHiINzX8pHV2vPYL
	st+EhHQuaJS2ca3pE8NQ2r/D5mE6Xz9wciAhPDqaW9cAxi+DjrnvlAuh
X-Gm-Gg: AZFdTZe7oi4hdaVgKIAsn6WAk17w9D1FdaM4xXOqPzevSkd1+BP2KzuJXcdbXcZl6rX
	yH02zuPoED8SA83e0OLCJt6WwRMNh7DtJfnmw5hZKNNtYf/zMFbMeG1AHX37sZ5nhvVtMCiUvEU
	wWBSQo8ZJRd5oB/lGCOSgddud7uZv2In8sUYzkGbrletij75v6tTkyyb+dGy9kpZVgp4z9PmG43
	SedgdUDA5eh7cuTSfJ5XszWxrZ/0PTHzSaSy94VAb3f5cJ5D+uSF3FkqJbf78NahIesxOm/9/OZ
	Elau4GnbmKebrXXvNkBwshLUxQUEiDBp0HEJXy3GDiPT4/6dZUdnuWwcVzUrT9MSc8JUXL4stm7
	bNUjyTRcFfiVfgsgXUWV6DTX7ZAxHKb/GuZri5BxUrTfCknOR6U9mOlX2+4MWU9JM8iAHyUzWWI
	NYgKuTEc2qZHXTZe36TQerLkYkLXZ0S7QxzQhrsehiOBKH+ZXAqvXVeLoFwuHmi1oqLy1lL1sep
	5k3KZ7ahoWAGXAbRgmst1pD4r+0COWnjN2wsrhSPNBG/1JWEoQVhWu0NEpEevZNpFEjy8lyrsps
	m+AnuamJ4iOZLCKZDyBziBYY+nv9WfYlqI9FGBDPbWW62+qYcwf+Pu8D0WJ3Fl+Cm6bgd5lOxSS
	L1fRJlHWAvysa2LM2FVc2nE5TfwnLJ7OdOEgRprlW+W2hg/b3PrVw
X-Received: by 2002:a05:6a00:2ea7:b0:8e3:8df6:2d86 with SMTP id d2e1a72fcca58-8e4fb4c04e0mr6372036b3a.6.1796904408129;
        Thu, 10 Dec 2026 04:06:48 -0800 (PST)
Received: from [192.168.10.194] (M014010134098.v4.enabler.ne.jp. [14.10.134.98])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e653220303sm1832968b3a.17.2026.12.10.04.06.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:06:47 -0800 (PST)
Message-ID: <acd10066-fc1c-4095-838d-f31f5b74eb9e@gmail.com>
Date: Thu, 10 Dec 2026 21:06:42 +0900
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
Subject: Re: [PATCH RFC v3 10/13] mmc: sdhci-at550: add SiRF AT550
 programmed-I/O host driver
To: Adrian Hunter <adrian.hunter@intel.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Russell King <linux@armlinux.org.uk>,
 Arnd Bergmann <arnd@arndb.de>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Linus Walleij <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
 linux-mmc@vger.kernel.org, linux-doc@vger.kernel.org, soc@lists.linux.dev
References: <20261127-at550-rfc-v1-v3-0-f2221008912b@gmail.com>
 <20261127-at550-rfc-v1-v3-10-f2221008912b@gmail.com>
 <4c6e8177-bd68-4ee9-8554-abacf1e2039f@intel.com>
Content-Language: en-US
From: Yogo Yoneda <yogo.0917.sabu@gmail.com>
In-Reply-To: <4c6e8177-bd68-4ee9-8554-abacf1e2039f@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Adrian,

thanks for the review.

On 03/12/2026 ..., Adrian Hunter wrote:
 >> +/* Standard SDHCI PIO only: do not assume CPU/PCI DMA address 
equivalence. */
 >
 > What has it got to do with PCI?

Nothing, the comment was wrong. For v4 I've rewritten it to say only why
DMA is not used: I have not verified yet at which addresses the
controller sees system memory, so the driver uses PIO for now.

 >> +    .quirks2 = SDHCI_QUIRK2_NO_1_8_V,
 >
 > But you are already using "no-1-8-v" property

Right, sdhci_get_property() already turns that into
SDHCI_QUIRK2_NO_1_8_V. As whether the IO lines can do 1.8 V is a board
property, I've dropped the quirk from the driver and kept no-1-8-v in the
board devicetree.

Thanks,
Yuugo

On 2026/12/03 17:16, Adrian Hunter wrote:
> On 27/11/2026 12:13, Yuugo Yoneda via B4 Relay wrote:
>> From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
>>
>> Add a platform SDHCI host driver for the SiRF AT550 using programmed
>> I/O, as CPU-to-controller DMA address translation is not yet validated.
>>
>> Use sdhci_pltfm_init() with default platform ops and
>> sdhci_pltfm_remove(), leaving bus width, clock limits, and
>> card-discovery constraints to the device tree.
>>
>> Signed-off-by: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
>> ---
>>   MAINTAINERS                    |  1 +
>>   drivers/mmc/host/Kconfig       | 10 +++++++++
>>   drivers/mmc/host/Makefile      |  2 ++
>>   drivers/mmc/host/sdhci-at550.c | 50 ++++++++++++++++++++++++++++++++++++++++++
>>   4 files changed, 63 insertions(+)
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 1164152dc..9d02a79a2 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -25858,6 +25858,7 @@ F:	Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
>>   F:	drivers/clocksource/timer-at550.c
>>   F:	drivers/input/touchscreen/at550-ts.c
>>   F:	drivers/irqchip/irq-at550.c
>> +F:	drivers/mmc/host/sdhci-at550.c
>>   
>>   SIS 190 ETHERNET DRIVER
>>   M:	Francois Romieu <romieu@fr.zoreil.com>
>> diff --git a/drivers/mmc/host/Kconfig b/drivers/mmc/host/Kconfig
>> index 79bfc425e..72e7c279a 100644
>> --- a/drivers/mmc/host/Kconfig
>> +++ b/drivers/mmc/host/Kconfig
>> @@ -1125,3 +1125,13 @@ config MMC_LITEX
>>   	  module will be called litex_mmc.
>>   
>>   	  If unsure, say N.
>> +
>> +config MMC_SDHCI_AT550
>> +	tristate "SiRF AT550 SDHCI host"
>> +	depends on MMC_SDHCI_PLTFM && OF
>> +	help
>> +	  Say Y to enable the AT550 removable SD host using programmed I/O.
>> +	  Firmware must configure the peripheral clock and pin multiplexing.
>> +	  DMA address translation is not supported by this initial driver.
>> +	  Card discovery and bus frequency are configured by the device tree.
>> +	  To build as a module, choose M; it will be called sdhci-at550.
>> diff --git a/drivers/mmc/host/Makefile b/drivers/mmc/host/Makefile
>> index fd043afab..6f7b0dd14 100644
>> --- a/drivers/mmc/host/Makefile
>> +++ b/drivers/mmc/host/Makefile
>> @@ -115,3 +115,5 @@ endif
>>   
>>   obj-$(CONFIG_MMC_SDHCI_XENON)	+= sdhci-xenon-driver.o
>>   sdhci-xenon-driver-y		+= sdhci-xenon.o sdhci-xenon-phy.o
>> +
>> +obj-$(CONFIG_MMC_SDHCI_AT550) += sdhci-at550.o
>> diff --git a/drivers/mmc/host/sdhci-at550.c b/drivers/mmc/host/sdhci-at550.c
>> new file mode 100644
>> index 000000000..c1f7399ad
>> --- /dev/null
>> +++ b/drivers/mmc/host/sdhci-at550.c
>> @@ -0,0 +1,50 @@
>> +// SPDX-License-Identifier: GPL-2.0-only
>> +/* Standard SDHCI PIO only: do not assume CPU/PCI DMA address equivalence. */
> What has it got to do with PCI?
>
>> +#include <linux/mmc/host.h>
>> +#include <linux/module.h>
>> +#include <linux/platform_device.h>
>> +
>> +#include "sdhci-pltfm.h"
>> +
>> +static const struct sdhci_pltfm_data at550_sdhci_data = {
>> +	.quirks = SDHCI_QUIRK_BROKEN_DMA | SDHCI_QUIRK_BROKEN_ADMA,
>> +	.quirks2 = SDHCI_QUIRK2_NO_1_8_V,
> But you are already using "no-1-8-v" property
>
>> +};
>> +
>> +static int at550_sdhci_probe(struct platform_device *pdev)
>> +{
>> +	struct sdhci_host *host;
>> +	int ret;
>> +
>> +	host = sdhci_pltfm_init(pdev, &at550_sdhci_data, 0);
>> +	if (IS_ERR(host))
>> +		return PTR_ERR(host);
>> +
>> +	ret = mmc_of_parse(host->mmc);
>> +	if (ret)
>> +		return ret;
>> +
>> +	sdhci_get_property(pdev);
>> +
>> +	return sdhci_add_host(host);
>> +}
>> +
>> +static const struct of_device_id at550_sdhci_of_match[] = {
>> +	{ .compatible = "sirf,at550-sdhci" },
>> +	{ }
>> +};
>> +MODULE_DEVICE_TABLE(of, at550_sdhci_of_match);
>> +
>> +static struct platform_driver at550_sdhci_driver = {
>> +	.probe = at550_sdhci_probe,
>> +	.remove = sdhci_pltfm_remove,
>> +	.driver = {
>> +		.name = "sdhci-at550",
>> +		.of_match_table = at550_sdhci_of_match,
>> +		.pm = &sdhci_pltfm_pmops,
>> +	},
>> +};
>> +module_platform_driver(at550_sdhci_driver);
>> +
>> +MODULE_DESCRIPTION("SiRF AT550 SDHCI PIO host");
>> +MODULE_LICENSE("GPL");
>>
