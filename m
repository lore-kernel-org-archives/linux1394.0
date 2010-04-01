Message-ID: <4BB4DF3F.9030903@s5r6.in-berlin.de>
Date: Thu, 01 Apr 2010 20:00:31 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 3/4] firewire: ohci: enable 1394a enhancements
References: <4BB4B0BF.7070806@ladisch.de>
In-Reply-To: <4BB4B0BF.7070806@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> The OHCI spec says that, if the programPhyEnable bit is set, the driver
> is responsible for configuring the IEEE1394a enhancements within the PHY
> and the link consistently.  So do this.

How do we find out whether 70% or merely 30% of all implementations
which concerns this are buggy?
-- 
Stefan Richter
-=====-==-=- -=-- ----=
http://arcgraph.de/sr/



