From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: ISO context usage
Message-ID: <20051213045049.GT19441@conscoop.ottawa.on.ca>
References: <439C0B98.1040500@joow.be>
Mime-Version: 1.0
In-Reply-To: <439C0B98.1040500@joow.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 12 20:52:03 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sun, Dec 11, 2005 at 12:20:56PM +0100, Pieter Palmers wrote:
> Hi all,
> 
> Am I correct if I say that when using libraw1394's multichannel receive 
> only one ISO context on an ohci card is used? The ohci1394 source code 
> seems to indicate this.

That is correct.

Cheers,
Jody

> 
> Thx,
> 
> Pieter
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Splunk Inc. Do you grep through log files
> for problems?  Stop!  Download the new AJAX search engine that makes
> searching your log files as easy as surfing the  web.  DOWNLOAD SPLUNK!
> http://ads.osdn.com/?ad_id=7637&alloc_id=16865&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



