Subject: Re: 2.6.12.1 removed EXPORT_SYMBOLs
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <00ec9080f7063d05ad43a695384e265c@gmail.com>
References: <00ec9080f7063d05ad43a695384e265c@gmail.com>
Message-Id: <1119722401.12949.65.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jun 25 11:09:05 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hani Mustafa <hani.mustafa@gmail.com>
Cc: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

If you are developing Linux1394 kernel code, please follow our
subversion and read the mailing list. The change was submitted in our
subversion in rev 1238 in December, 2004. There have been a few
discussions on linux1394-devel about exactly this issue over the past 6
months. 
We can revert the changes when you submit your code for inclusion into
our subversion.

On Sat, 2005-06-25 at 20:34 +0300, Hani Mustafa wrote:
> Hello Folks,
> 
> I was trying to make my sbp2 target implementation work on 2.6.12.1 
> (which was compiling fine on 2.6.11.x), and I noticed some missing 
> functions: hpsb_nodeid_get_entry() and csr1212_new_csr_offset(). Are 
> there alternative functions that I'm missing?
> 
> Best Regards,
> 
> ~Hani Mustafa





