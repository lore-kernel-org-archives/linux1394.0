Message-ID: <481DCD30.5060709@s5r6.in-berlin.de>
Date: Sun, 04 May 2008 16:50:24 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: On patch "Let scsi_cmnd->cmnd use request->cmd buffer"
References: <tkrat.5db1d90bfe8d480e@s5r6.in-berlin.de>
	<481DA8EF.3010405@panasas.com>
	<tkrat.46744b15c43493a1@s5r6.in-berlin.de>
	<tkrat.4814bd8a1738df8c@s5r6.in-berlin.de>
	<481DBBE7.3060602@panasas.com> <481DBE1C.90701@panasas.com>
In-Reply-To: <481DBE1C.90701@panasas.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Boaz Harrosh <bharrosh@panasas.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-scsi@vger.kernel.org

Boaz Harrosh wrote:
> its fine not to set .max_cmd_len. If not set the midlayer will
> assume 12. So the code you sent is fine as is.

Ah right, it's explained in scsi_host.h.  Thanks.
-- 
Stefan Richter
-=====-==--- -=-= --=--
http://arcgraph.de/sr/



