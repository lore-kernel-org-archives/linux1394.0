Message-ID: <4027CA75.6030604@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: Re: raw1394_iso_recv_flush()
References: <402441AD.4050105@key.net> <3038.1076310702@www1.gmx.net>
In-Reply-To: <3038.1076310702@www1.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  9 10:01:09 2004
Content-Type: text/plain;
	charset="us-ascii";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

Alexander Neundorf wrote:
>  > What is the correct way to use the subject?
>  > 
>  > I want to sync off the sync bit of a start of frame, then loop_iterate 
>  > to get data. But that might not drain the bus. So I have to call this 
>  > guy. But I need to have timeout too, so I precursor any loop_iterate 
>  > with a 5 second poll(). What exactly is the pattern one would use to 
> get 
>  > all of a fixed amount of data as quick as possible, but also support 
> the 
>  > timeout of 5 seconds? I don't want to wait 5 seconds to get all the 
> data 
>  > when it's really there.
>  
> I use it this way: I start an iso recv and receive data. I know how much
> packets
> I want to receive. I start receiving. My main loop has a timeout of 0.1
> seconds. If
> it happens that I didn't receive new iso packets for let's say 0.5 seconds,
> but I
> still don't have them all, I call iso_recv_flush(). The flushed packets 
> will
> be
> received via your normal iso recv handler.

So does a flush do an implicent loop_iterate then?

-- 
Travis Griggs
Objologist
Key Technology
"Only two things are infinite, the universe and human stupidity, and I'm 
not sure about the former." - Albert Einstein

-----------------------------------------
This email message is intended only for the addressee(s) and contains information that may be confidential to and/or copyrighted by Key Technology.  If you are not the intended recipient, please notify the sender by reply email and immediately delete this email.  Use, disclosure or reproduction of this email by anyone other than the intended recipient(s) is strictly prohibited.  Any views expressed in the email are those of the individual sender unless the sender expressly states them to be the views of Key Technology.  No representation is made that this email or any attachments are free of viruses.  Virus scanning is recommended and is the responsibility of the recipient.




