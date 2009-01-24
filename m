Message-ID: <497B9636.9090209@s5r6.in-berlin.de>
Date: Sat, 24 Jan 2009 23:29:10 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH RFT 6/7] ieee1394: sbp2: add workarounds for 2nd and 3rd
	generation iPods
References: <tkrat.6fe4fe5b72231863@s5r6.in-berlin.de>
	<tkrat.9cf7aabbf7a0af4a@s5r6.in-berlin.de>
In-Reply-To: <tkrat.9cf7aabbf7a0af4a@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Stefan Richter wrote:
> According to https://bugs.launchpad.net/bugs/294391
>   - 3rd generation iPods need the "fix capacity" workaround after all
>     (apparently they crash after the last sector was accessed),

Bug update:  This workaround alone does not prevent I/O errors later on.
-- 
Stefan Richter
-=====-==--= ---= ==---
http://arcgraph.de/sr/



