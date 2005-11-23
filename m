Message-ID: <20051123094312.16887.qmail@web33515.mail.mud.yahoo.com>
From: "Phani Babu G." <phani_babu_99@yahoo.com>
Subject: Re: oops in _csr1212_destroy_keyval
In-Reply-To: <43838336.1070602@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-355790105-1132738992=:16365"
Content-Transfer-Encoding: 8bit
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 23 01:44:05 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

--0-355790105-1132738992=:16365
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit

Hi Stefan/all,
   
  We are not able to find the source for the config-rom-2.4 . Is the code available still?.Is there any other link thorugh which it might be accessed. We tried accessing it through the 1394.org page, but we were'nt able to. 

  Regards
  Phani Babu
   
  

Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
  Phani Babu G. wrote:
> Some times i come across the listed oops. Its a linux 2.4.20 box using
> revision 1181.

You are obviously using the config-rom-2.4 branch of linux1394.org's 
drivers. You should either update to the very latest revision of this 
branch (rev 1181 does contain bugs WRT memory allocations/ 
deallocations) or switch to the stock linux-2.4 branch. I don't know 
though if newer driver revisions still work in Linux 2.4.20. I would 
hope so.

Changelog and last checkouts from svn.linux1394.org can be found here:
http://me.in-berlin.de/~s5r6/linux1394/historic/
If you don't need the config-rom-2.4 branch's features, the 1394 drivers 
in the latest Linux 2.4 subrelease should be fine.
-- 
Stefan Richter
-=====-=-=-= =-== =-==-
http://arcgraph.de/sr/


-------------------------------------------------------
This SF.Net email is sponsored by the JBoss Inc. Get Certified Today
Register for a JBoss Training Course. Free Certification Exam
for All Training Attendees Through End of 2005. For more info visit:
http://ads.osdn.com/?ad_id=7628&alloc_id=16845&op=click
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel
  


		
---------------------------------
 Yahoo! FareChase - Search multiple travel sites in one click.  
--0-355790105-1132738992=:16365
Content-Transfer-Encoding: 8bit
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"

<DIV>Hi Stefan/all,</DIV>  <DIV>&nbsp;</DIV>  <DIV>We are not able to find the source for the config-rom-2.4 . Is the code available still?.Is there any other link thorugh which it might be accessed. We tried accessing it through the 1394.org page, but we were'nt able to. <BR></DIV>  <DIV>Regards</DIV>  <DIV>Phani Babu</DIV>  <DIV>&nbsp;</DIV>  <DIV><BR><BR><B><I>Stefan Richter &lt;stefanr@s5r6.in-berlin.de&gt;</I></B> wrote:</DIV>  <BLOCKQUOTE class=replbq style="PADDING-LEFT: 5px; MARGIN-LEFT: 5px; BORDER-LEFT: #1010ff 2px solid">Phani Babu G. wrote:<BR>&gt; Some times i come across the listed oops. Its a linux 2.4.20 box using<BR>&gt; revision 1181.<BR><BR>You are obviously using the config-rom-2.4 branch of linux1394.org's <BR>drivers. You should either update to the very latest revision of this <BR>branch (rev 1181 does contain bugs WRT memory allocations/ <BR>deallocations) or switch to the stock linux-2.4 branch. I don't know <BR>though if newer driver revisions still work in
 Linux 2.4.20. I would <BR>hope so.<BR><BR>Changelog and last checkouts from svn.linux1394.org can be found here:<BR>http://me.in-berlin.de/~s5r6/linux1394/historic/<BR>If you don't need the config-rom-2.4 branch's features, the 1394 drivers <BR>in the latest Linux 2.4 subrelease should be fine.<BR>-- <BR>Stefan Richter<BR>-=====-=-=-= =-== =-==-<BR>http://arcgraph.de/sr/<BR><BR><BR>-------------------------------------------------------<BR>This SF.Net email is sponsored by the JBoss Inc. Get Certified Today<BR>Register for a JBoss Training Course. Free Certification Exam<BR>for All Training Attendees Through End of 2005. For more info visit:<BR>http://ads.osdn.com/?ad_id=7628&amp;alloc_id=16845&amp;op=click<BR>_______________________________________________<BR>mailing list linux1394-devel@lists.sourceforge.net<BR>https://lists.sourceforge.net/lists/listinfo/linux1394-devel<BR></BLOCKQUOTE>  <DIV><BR></DIV><p>
		<hr size=1> <a href="http://us.lrd.yahoo.com/_ylc=X3oDMTFqODRtdXQ4BF9TAzMyOTc1MDIEX3MDOTY2ODgxNjkEcG9zAzEEc2VjA21haWwtZm9vdGVyBHNsawNmYw--/SIG=110oav78o/**http%3a//farechase.yahoo.com/">Yahoo! FareChase - Search multiple travel sites in one click.</a>

 

 
--0-355790105-1132738992=:16365--



