Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230020;
	b=bjRENAunZPFJaPsg1R9VLMqSLYc6ZWwe8RanoVdIXWZdR/2oxlkBi+oPZ78gIbsn/ec/
	 HWpAMN9ev6IGzUEnyhqEnmrCIRCj51oUBhvXNxa+cJ9QbUX4ZRK+Q8wk4aXyxCNM94ki+
	 uKAhrJbEK5Kz4uto3j3wq5tOri+3XKo55kk01yn5ZoB2mZCD/Gag/+riVMcNEPuDW6SKl
	 twPU/HwWIviHKHaxB+xPR8HMMxs3ZcUrdDhYlcKX4sySa1HJgjrXuce6YAVfxKyP2/4VD
	 lmNQBtXaKhugffBGh8F9WZqVaDDlgRyalEAV7/wslysWiX//+WKqSwsyZFvtHXS3yGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230020;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=f8fkbbK3lKHUKueWJmPzyM8h1sCtpFkiwk0alCWc2ME=;
	b=QOb4Kl0EPppUDcmVpZhdynABsSb32pztalMv5ia8A4IJBgvd93WldYDeaie4WcIkdELD
	 GeEHwgAWWrCLSuL4ZMqBMW/O8y18c+4avNtzgjqZatKdiVTi68exVUwEM3kBBIhbjLz6+
	 HQkcuba3UdG+xqpWPDuDzyNSo6zZjF2vnim3GkumwSlTRCRbSpAPHZiWV83jP/5dENujs
	 AMveqg+w42EqRQ1c95UqhEhlxEgbZOIfxlNjEfSJYnGJ0ZJWybgxij/zJd1LBLbfUdt5/
	 VWciBV2Wr+gyHSGcHgISd44EjFaYDcua53M85S4J/QY1AAT+RDQBFb7z7V8hbTznXDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C671A606A339;
	Mon, 14 Dec 2026 06:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C671A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3A46F68BEB; Mon, 14 Dec 2026 07:33:30 +0100 (CET)
Date: Mon, 14 Dec 2026 07:33:30 +0100
From: Christoph Hellwig <hch@lst.de>
To: Brian Cain <bcain@kernel.org>
Cc: linux-hexagon@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: bool cmpxchg issue on hexagon
Message-ID: <20261214063330.GB7223@lst.de>
X-Mailing-List: linux-hexagon@vger.kernel.org
List-Id: <linux-hexagon.vger.kernel.org>
List-Post: <mailto:linux-hexagon@vger.kernel.org>
List-Help: <mailto:linux-hexagon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hexagon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hexagon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hexagon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.17 (2007-11-01)

Hi Brian,

sashiko reported an issue on a nvme patch adding a cmpxchg on bool
operation on hexagon.  This is a pattern that already exists elsewhere
in the kernel and probably wants addressing in the hexagon arch code:

https://sashiko.dev/#/patchset/20261214-nvme-awupf-v2-1-cef9745f09f1%40gmail.com
