Subject: Re: small patch to libraw1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <41A73B64.3090106@ict.tuwien.ac.at>
References: <23563.1092061515@www6.gmx.net>
	 <1101408127.20915.28.camel@kino.dennedy.org>
	 <41A73B64.3090106@ict.tuwien.ac.at>
Message-Id: <1101485674.3815.17.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 26 08:20:08 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, t-stop@gmx.de

Manfred, first, thank you for paying attention. I am glad to know
someone is reviewing these changes with the release very imminent. 

On Fri, 2004-11-26 at 15:19 +0100, Manfred Weihs wrote:
> However, I am not sure, whether this change (introduced in revision 128) 
> could be dangerous. It relies on the fact that struct raw1394_khost_list 
> and struct raw1394_portinfo are the same. If there is a change in just 
> one of both structs, we would have to switch back to the behaviour of 
> revision 105 (khl is read into a buffer and then its components are 
> copied to pinf).
> Maybe we should at least add a comment pointing out this potential problem.

Correct. I did think to myself, that this operation is not obvious or
transparant because you have to analyse the structs and kernel raw1394
to see it is all ok. I will add a comment.





