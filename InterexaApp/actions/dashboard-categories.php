<?php

class catadd extends JX_Action implements JX_ActionI
{
    public function __construct()
    {
        $this->setTitle('Create Category');
    }

    public function getAction()
    {
        global $JX_db;
        if (isset($_POST['catbtn'])) {

            $powner = $_SESSION['uid'];
            $title = $_POST['name'];
            $content = $_POST['summary'];
            $blog = $_POST['parent'];
            $pimage = null;//$_FILES['image']['name'];
            $pimageu = null;//$_FILES['image'];
            $author = intval($_SESSION['uid']);
            $parent = $_POST['parent'];

            $sql = "INSERT INTO `categories`(`name`, `description`, `parent`, `image`, `owner`,`author`) VALUES ('$title','$content','$parent','$pimage','$powner','$author')";
             if ($JX_db->query($sql)) {
                    echo "<div class='alert w3-flat-wet-asphalt alert-dismissible fade show' role='alert'>";
                    echo "<strong>Content Created!</strong> Category was created Sucessfully.";
                    echo "<button type='button' class='btn-close w3-white' data-bs-dismiss='alert' aria-label='Close'></button>";
                    echo "</div>";
                }else {
                echo "<div class='alert w3-border w3-border-red w3-leftbar alert-dismissible fade show' role='alert'>";
                echo "<strong>Content Error!</strong> Something went wrong, please check<br>your fields to correct the errors.";
                echo "<button type='button' class='btn-close w3-white' data-bs-dismiss='alert' aria-label='Close'></button>";
                echo "</div>";
            }
        } 

        include 'containers/cats/create.php';
    }
}

class catupdate extends JX_Action implements JX_ActionI
{
    public function __construct()
    {
        $this->setTitle('Category update');
    }

    public function getAction()
    {
        global $db, $Url, $Me;

        if ($Url->post('update') !== null) {
            $lg = $_FILES['image'];
            $title = $Url->post('title');
            $body = $Url->post('content');
            $keywords = $Url->post('keyword');
            $owner  = $Url->get('b');
            $blog = $Url->post('parent');
            $pid = $Url->get('cid');
            $logo = $_FILES['image']['name'];
            $author = $Me->username();

            if (UploadpostImage($lg)) {
                $sql = "UPDATE `categories` SET `name`='$title',`description`='$body',`image`='$logo',`owner`='$owner',`parent`='$blog',`keywords`='$keywords',`author`='$author',`updated`=CURRENT_TIMESTAMP WHERE `id` = '$pid'";
                if ($db->Query($sql)) {
                    echo "<div class='alert w3-green alert-dismissible fade show' role='alert'>";
                    echo "<strong>Content Alert!</strong> the Category was successfully updated.<br>";
                    echo "<button type='button' class='btn-close w3-white' data-bs-dismiss='alert' aria-label='Close'></button>";
                    echo "</div>";
                }
            } else {
                echo "<div class='alert w3-border w3-border-red w3-leftbar alert-dismissible fade show' role='alert'>";
                echo "<strong>Content Error!</strong> Something went wrong, please check<br>your fields to correct the errors.";
                echo "<button type='button' class='btn-close w3-white' data-bs-dismiss='alert' aria-label='Close'></button>";
                echo "</div>";
            }
        }
        include 'containers/cat/cat-update.php';
    }
}

class cats extends JX_Action implements JX_ActionI
{
    public function __construct()
    {
        $this->setTitle('Categoery List');
    }

    public function getAction()
    {
        global $db, $Url;

        if ($Url->get('del') !== null) {
            $id = $Url->get('del');
            $code = $Url->get('b');
            echo "<div class='alert w3-border w3-border-red w3-leftbar alert-dismissible fade show' role='alert'>";
            echo "<strong>Content Alert!</strong><br> Are you Sure, You want to delete this Category?.<br>";
            echo "<br><a href='admin?b=$code&action=cats&yesdel=$id' class='btn btn-danger '>Comfrim Delete</a>";
            echo "<button type='button' class='btn-close w3-white' data-bs-dismiss='alert' aria-label='Close'></button>";
            echo "</div>";
        }

        if ($Url->get('yesdel') !== null) {
            global $JX_db;
            $id = $Url->get('yesdel');

            $sql = "DELETE FROM `categories` WHERE `id`=$id";
            if ($JX_db->query($sql)) {
                echo "<div class='alert w3-red alert-dismissible fade show' role='alert'>";
                echo "<strong>Content Alert!</strong> the Category has successfully deleted.<br>";
                echo "<button type='button' class='btn-close w3-white' data-bs-dismiss='alert' aria-label='Close'></button>";
                echo "</div>";
            }
        }

        include 'containers/cat/cat-list.php';
    }
}

class catdel extends JX_Action implements JX_ActionI
{
    public function getAction()
    {
        global $db, $Url;
        if ($Url->get('del') !== null) {
            $id = $Url->get('del');
            $code = $Url->get('b');
            echo "<div class='alert w3-border w3-border-red w3-leftbar alert-dismissible fade show' role='alert'>";
            echo "<strong>Content Alert!</strong><br> Are you Sure, You want to delete this Category?.<br>";
            echo "<br><a href='admin?b=$code&action=catdel&yesdel=$id' class='btn btn-danger '>Comfrim Delete</a>";
            echo "<button type='button' class='btn-close w3-white' data-bs-dismiss='alert' aria-label='Close'></button>";
            echo "</div>";
        }

        if ($Url->get('yesdel') !== null) {
            $id = $Url->get('yesdel');

            $sql = "DELETE FROM `categories` WHERE `id`=$id";
            if ($db->Query($sql)) {
                echo "<div class='alert w3-red alert-dismissible fade show' role='alert'>";
                echo "<strong>Content Alert!</strong> the Category has successfully deleted.<br>";
                echo "<button type='button' class='btn-close w3-white' data-bs-dismiss='alert' aria-label='Close'></button>";
                echo "</div>";
            }
        }
    }
}
