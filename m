Subject: Re: [Freebob-devel] firmware version
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <4250F87D.9060800@joow.be>
References: <424D4F42.3000701@joow.be> <200504020043.35461.wagi@monom.org>
	 <424E5F49.50908@joow.be> <20050404031822.GE1111@conscoop.ottawa.on.ca>
	 <4250F87D.9060800@joow.be>
Message-Id: <1112622454.21723.9.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  4 06:49:19 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Jody McIntyre <scjody@modernduck.com>, freebob-devel@lists.sourceforge.net, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2005-04-04 at 10:19 +0200, Pieter Palmers wrote:
> One way or another, the freebob backend stops working when upgrading 
> ieee1394 to a version higher than SVN1270.
> I didn't do any bug-spotting, I just tracked the maximum svn I could use.
> The svn log for 1271 shows that there have been some changes regarding 
> DMA on ohci1394.c, so I assume it has something to do with that. 
[...]
> If I remeber correctly it system stopped receiving the ISO 
> stream.
Pieter, I took a look into the message you sent to me, I saw the diff in
svn, and nothing glared at me, although I am not highly experienced. ISO
receive still works for me on DV. If I happen to come by some bucks, I
will pickup a freebob device and provide assistance.






