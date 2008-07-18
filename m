Message-ID: <4880C705.1090705@s5r6.in-berlin.de>
Date: Fri, 18 Jul 2008 18:38:29 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch v2] fw_send_request_sync()
References: <20080717194730.GA30531@redhat.com>
	<487FCC5F.1030804@s5r6.in-berlin.de>
In-Reply-To: <487FCC5F.1030804@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> the removal of wait_for_completion at the call sites _may_ make one or
> another #include <linux/completion.h> unnecessary.

No, grep quickly shows that I guessed wrong.
-- 
Stefan Richter
-=====-==--- -=== =--=-
http://arcgraph.de/sr/



