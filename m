Message-ID: <857f673d050121174314d9ba91@mail.gmail.com>
From: Dasha Hu <dasha.hu@gmail.com>
Reply-To: Dasha Hu <dasha.hu@gmail.com>
Subject: "io_request_lock" in kernel 2.4
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 21 17:44:33 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

For some reasons, I always work under kernel 2.4.XX.

I find "io_request_lock" used in "sbp2scsi_complete_command" of
sbp2.c. I don't understand why it's. There is the end of one SCSI
command. But it locks request! Is it right?

I look up in 2.6. SBP2 uses "host_lock" that is a new member of Scsi_Host.

Could anyone explain it for me? I doubt my machine is deadlock by
"io_request_lock" in some kind of situation.



