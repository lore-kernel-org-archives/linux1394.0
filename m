Subject: Re: [KJ] Re: [UPDATE PATCH] ieee1394/sbp2: use ssleep() instead of
	schedule_timeout()
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <29495f1d0501182227739e369f@mail.gmail.com>
References: <20050107213400.GD2924@us.ibm.com>
	 <17a9eec54394ded0a28295a6548a5c65@localhost>
	 <20050110173945.GB3099@us.ibm.com>
	 <1105678375.7830.81.camel@kino.dennedy.org>
	 <29495f1d0501182227739e369f@mail.gmail.com>
Message-Id: <1107458718.2759.31.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  3 11:32:52 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Nish Aravamudan <nish.aravamudan@gmail.com>
Cc: Nishanth Aravamudan <nacc@us.ibm.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2005-01-18 at 22:27 -0800, Nish Aravamudan wrote:
> Yes, this is an ACK for Stefan's change. Although the exact code he
> produced is not quite accurate. It would be most accurate to use
> 
> msleep_interruptible(1000);
> if (signals_pending(current) {
>        sbp2_remove_device(scsi_id);
>        return -EINTR;
> }
committed to svn.





