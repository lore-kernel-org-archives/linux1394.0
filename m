Subject: Re: latest svn commits fail quick on test program
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <b09a031e5d7843dd86eb1684e66808a8@key.net>
References: <163ec726baf19bf0145f7b7b2d9558b3@key.net>
	 <1119921026.19799.43.camel@kino.dennedy.org>
	 <1119927107.19799.53.camel@kino.dennedy.org>
	 <1119928926.19799.55.camel@kino.dennedy.org>
	 <1119931179.19799.70.camel@kino.dennedy.org>
	 <251f9c45219c0838378f383a0385a8f3@key.net>
	 <1120082086.25002.119.camel@kino.dennedy.org>
	 <b09a031e5d7843dd86eb1684e66808a8@key.net>
Message-Id: <1120091760.25002.134.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 29 17:47:44 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2005-06-29 at 17:27 -0700, Travis Griggs wrote:
> Do you see any problem with just using the 0 for prebuffer? The whole 

Not usually. If you are running with very few buffers and getting
dropped packets at the very begining and you need every packet, I think
prebuffer would help. But if you need every packet, then you best run
with more buffers anyways.

> prebuffer packets is just at first when it's getting going right? Once 
> emptied, I assume it never comes into play again.

Correct





