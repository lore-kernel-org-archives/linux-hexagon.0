Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329279;
	b=R//oAeH8fTGPrq5hrMF7xbfaFKZSFjcSLuZjwVFrX77jMZMQmMZwi/hPWjB/0EngIPct
	 +9/R1y7KKpSQ+nPiVFsUcmAE2uMAI5OYCgeWJ4WxWlqzt6Ns2HTbfs/dhZROHsxjZNn8G
	 /cquijp1XToeSJ9i4yQC5oJmxM8fFv9cSH5QYBmEQUI1nLN01NGyjz8cXNYNfgBVSVqni
	 yY55Dk/xOrKL+J54J7WQsnoWbJEVZW4YfuWpwZjKeOOHO2ycRAat6RmqxqYwJb3dWFcJp
	 2It34Gdx862hlinUkaa299JwxHzelveiuu5iOn1qjtJqcyRs1Y50ulJi1FV+KFAvTUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=35OfLOnyYgNQNXpZUag2biUxJ94pWwN+j7saIZJuWUQ=;
	b=lBZhJzw2jIUIRWpJR9u8CxicENHkM0t1u8JEfcZq78MItpiXClo2JmmaTn12ssLR9ATH
	 pnwjSAXylVJO5YasypFJFez5BUL8IpLcCNbX6jgTrW7pjwqd6X51mBUeyHRdAziVY0J6h
	 7mde2EJB9xlRBASAY2QVncS27lD40wsLHnJXgcEw85+4mxMSg3PPdewKR+1z0LCiKDaWD
	 EgYt7uTDBg539YHiIwnValdWMimzR3jMX9jmG2MJKYXggPMldJDZX9aP3U1xIE3xwtBUh
	 KGi7zwLv3ClC8uWOSipxgzthJ5MM0e8gNSLKDEWHbwSvx0g9lb28ZKQrB2VH/VTJaKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bWrAtevx;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA1C7606A31D
	for <linux-hexagon@vger.kernel.org>; Tue, 15 Dec 2026 10:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA1C7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bWrAtevx
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so450998f8f.0
        for <linux-hexagon@vger.kernel.org>; Tue, 15 Dec 2026 02:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329277; x=1797934077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=35OfLOnyYgNQNXpZUag2biUxJ94pWwN+j7saIZJuWUQ=;
        b=bWrAtevxaMTau7CgZsdnuFrUxK1FBynn7IZgbpcto+UMgv2FP6hf8Ug1rcE+/5eHiX
         VrvA3aMesIlRAaY2yZIVHxNQjZwXn9/DTVC00jzBGD6xc7H9XP/z/U0clIZPgH7ojVXk
         O6FD4lfEj/mwQsMHQhkPg/YBGrN/ZlpgIDzfJS/AWmCseWg7vGoQj2WjsRG/OTRVw/Lm
         cdSkJw0+gkJhFr3SpLjjhUqhWrt470hODsI555FTMjQOobeThUi5aZfvKpqFGJc422Be
         krmG1jLrIycYzE6+le3fTQDRxOpPbM+1K7c+oBKZvuxkf9y1Vx1Ags1y3MuOxIjTYV87
         fomg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329277; x=1797934077;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35OfLOnyYgNQNXpZUag2biUxJ94pWwN+j7saIZJuWUQ=;
        b=QsTXh6Wxee6zJcu3aFsT6H583qUTe4u8RLJpUO0XEQNDm5q7Tgby0Vk2XB2wTMWtLf
         /kvm9wAFAFVoCDi70W7VDUSPskRdUvt3PmDHn42SO0PQJ3O7KhXagoDob4H/GL6Z37Sy
         w93qC/eDG1VVWyfGri+wkEQvyfBz/Q/UAY1/yLyeHzjbhNUi+nAdV6KlKuBD6N0u0MQY
         zZR4AwVVsvrHlxRZdtsqIr9pfEElLToMh6UxhsGNWLWbZ6Hxr21uVCzi9LasIBvq69g9
         SKvpxeRrPeoNthqkbq3YfyvN0C37mM/a5qGDwbc656RIjE4l51l2y/jGI2ltI+peF8UG
         01iw==
X-Forwarded-Encrypted: i=1; AL+hErED7b0Bg9uSE3o1jcnffkHVLoj6I2uBUA5VOHUPP+HWqRQncUGn1PUq/WVgJDw2HHG1KYXrWfdJN5TyJhn1@vger.kernel.org
X-Gm-Message-State: AB4q+uG6FRZu9OCxdmzcwiwI4dOvCCjc+jtj2vqos0oNKH5QozVTvJ/0
	yGqJd4xteF+IHrrTS+VhcqbpfPbiYXXtmHnSTe0hGnTfcc1ywiG/3C7i
X-Gm-Gg: AZFdTZfw02O6xlY3eY3KnL7rZJzgjF0LRYZ1Y7rbSlFXGJiceOAw5vFvIb/PPNSNAuS
	VhS3Kl1laWcTKDiIM2qSZ+UlNu+j8UPDOX2ri3FE5Q6HvgcPy7UTND2BWC2NOWDC5xpAo5tyrJR
	rMjfFUAglu6lnyWg/0okG3Sirm5UOkkEnW6D/XrmwGSholpapvF8fqPdbf4j4Usgx4YChDZpFJi
	9+u2ubg+bx0mCzCJs6rJVz32ZjA3Yi7/k37D+NKD44vRJkgaN7bYrUcbTEZhrpTS8/0uc3unx+v
	q8B4xygMfAG7azHC+HbgikAPeIvzgVN05EXxSN2jYFVh5HOs+PN9yMRWfXe1JAhEROI+o5eQ8i/
	pcKa6PJ6G9JCXmMYE9iZXRVpAEQuEgSFeUSOyEsOiCj8tbfWoU61Tq3rlmIU6PvK99sUi612PlQ
	aDTLoiZERNF6Bx+CObIAfaZddTaWK0TAdFJb3sC5PrgiOuEJL14W5vQ+kXAisDihr8b2isgfx1J
	Fcl8ZtfUYCrV9GKGNH++nfue6mn9u8AGd3asL+8EZfCiniqwtxD6LFsLWspHLtL2Vu1DAwLeFkI
	Fmb4zdUndz7lSb7lHgaNl63PnLeKR/nToWnXEmQSjAYkFIBE4hqbqIh4aywKupONtA==
X-Received: by 2002:a5d:5d02:0:b0:4a4:d03b:ef34 with SMTP id ffacd0b85a97d-4e9243a90bamr2813851f8f.17.1797329277173;
        Tue, 15 Dec 2026 02:07:57 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5820sm2364053f8f.27.2026.12.15.02.07.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:07:56 -0800 (PST)
Date: Tue, 15 Dec 2026 10:07:55 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Brian Cain <bcain@kernel.org>, linux-hexagon@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: bool cmpxchg issue on hexagon
Message-ID: <20261215100755.551f8788@pumpkin>
In-Reply-To: <20261214063330.GB7223@lst.de>
References: <20261214063330.GB7223@lst.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-hexagon@vger.kernel.org
List-Id: <linux-hexagon.vger.kernel.org>
List-Post: <mailto:linux-hexagon@vger.kernel.org>
List-Help: <mailto:linux-hexagon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hexagon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hexagon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hexagon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 07:33:30 +0100
Christoph Hellwig <hch@lst.de> wrote:

> Hi Brian,
> 
> sashiko reported an issue on a nvme patch adding a cmpxchg on bool
> operation on hexagon.  This is a pattern that already exists elsewhere
> in the kernel and probably wants addressing in the hexagon arch code:
> 
> https://sashiko.dev/#/patchset/20261214-nvme-awupf-v2-1-cef9745f09f1%40gmail.com
> 

This isn't a 'bool' problem, it is a misaligned 32bit atomic problem.
I'm sure the generic software support for 8 and 16 bit atomics
does a 32bit access on the aligned pointer.

David
