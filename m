From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="========GMXBoundary265181081414888"
Subject: kernel oops in 2.4 branch
Message-ID: <26518.1081414888@www42.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr  8 02:02:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

This is a MIME encapsulated multipart message -
please use a MIME-compliant e-mail program to open it.

Dies ist eine mehrteilige Nachricht im MIME-Format -
bitte verwenden Sie zum Lesen ein MIME-konformes Mailprogramm.

--========GMXBoundary265181081414888
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit

Hi,  
  
with a new firewire device I get reproducible kernel oopses when plugging it
in (it's a camera).  
I never debugged such problems, so I don't know how to proceed.  
Here is the output:  
  
 Unable to handle kernel NULL pointer dereference at virtual address  
00000000  
*pde = 00000000  
Oops: 0000  
CPU:    0  
EIP:    0010:[<ca8521d7>]    Not tainted  
EFLAGS: 00010246  
eax: 00000000   ebx: 00000000   ecx: c7a0a000   edx: 00000000  
esi: 0000000d   edi: c5eb0000   ebp: c5eb0000   esp: c49a1f9c  
ds: 0018   es: 0018   ss: 0018  
Process knodemgrd_0 (pid: 104, stackpage=c49a1000)  
Stack: 00000000 ffffffc2 c5eb00ec ca852241 c5eb0000 0000000d c78aa3f8  
c49a0000  
       00000004 0000000d ca852476 c78aa3f8 0000000d 00000f00 c5fdde7c  
c78aa3f8  
       c1171c00 c78aa3fc c78aa40c 00000000 c5eb0000 c0105548 c78aa3f8  
00000078  
Call Trace:    [<ca852241>] [<ca852476>] [<c0105548>]  
  
Code: 8b 18 3d 34 59 85 ca 75 e2 5b 5e 5f c3 55 57 56 53 8b 44 24  
  
I know there is a tool to map the call trace back to function names, but I
forgot its name and how to use it.  
Are such bugs still fixed in the 2.4 branch or should I switch to kernel 2.6
?  
Attached is the output from /var/log/messages. I started the computer,
logged in, and then plugged the 
camera several times in and out. Then the output started to appear on the
screen instead of going to the log 
file.  
 
Thanks for any help  
Alex  
  

-- 
NEU : GMX Internet.FreeDSL
Ab sofort DSL-Tarif ohne Grundgebühr: http://www.gmx.net/info
--========GMXBoundary265181081414888
Content-Type: application/x-gzip; name="var_log_messages.gz"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="var_log_messages.gz"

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

--========GMXBoundary265181081414888--




