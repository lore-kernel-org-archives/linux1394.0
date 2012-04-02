Date: Mon, 2 Apr 2012 17:40:57 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: handle register access failure in SClk
	domain
Message-ID: <20120402174057.6014e553@stein>
In-Reply-To: <CACVXFVPydg5_BiRJV0Vwa1biXBkwd4_pqQ9yyqKU_+aq+bv12Q@mail.gmail.com>
References: <20120402005747.5de68180@stein>
	<CACVXFVPydg5_BiRJV0Vwa1biXBkwd4_pqQ9yyqKU_+aq+bv12Q@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ming Lei <ming.lei@canonical.com>
Cc: Nils Cant <nils@krash.be>, Vianney <vidac2000@yahoo.fr>, Joel Bourrigaud <joel@bourrigaud.info>, =?UTF-8?B?QmrDuHJuIEZvcmJvcmQ=?= <bforbord@broadpark.no>, Marc Legris <marc.legris@canonical.com>, Nikita Kitaev <nikitakit@gmail.com>, Robrecht Dewaele <robrecht.dewaele@gmail.com>, Kroon <kroon@sun.ac.za>, linux1394-devel@lists.sourceforge.net, Klaus Pedersen <projectu@gmail.com>

On Apr 02 Ming Lei wrote:
> Marc, remember that you have the Dell laptop at hand, so could you help
> to do the test? If yes, I can build a kernel package on upstream kernel
> with Stefan's patch and send the link to you.

I possibly included a wrong email address of Marc's in my patch posting...

Anyway; to apply the patch without extensive conflict resolution you need
either 3.4-rc1, or one of 3.{1,2,3} with kernel.org's linux1394.git #master
pulled in.  Alternatively I used to have firewire combo patches at
http://user.in-berlin.de/~s5r6/linux1394/updates/ but these are a little
bit behind right now.
-- 
Stefan Richter
-=====-===-- -=-- ---=-
http://arcgraph.de/sr/



